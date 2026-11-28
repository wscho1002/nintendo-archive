#!/usr/bin/env python3
"""Conservative Japanese boxart matching for Nintendo Archive V2.

Python 3.10+. Optional: pip install pykakasi==2.3.0 (review suggestions only).
Set SUPABASE_ACCESS_TOKEN (personal access token, never commit it).
Default is dry-run: python scripts/match_libretro.py
Write results: python scripts/match_libretro.py --apply
Priority: --platform gbc vb wii 3ds wiiu
Optional --aliases approved.json: {"platform-id":{"exact Japanese title":"exact filename.png"}}
Optional --self-test runs offline matching tests.
Queue is administrator-only; see public.libretro_cover_matches in Supabase.
"""
import argparse
import collections
import difflib
import html.parser
import json
import os
import re
import sys
import unicodedata
import urllib.parse
import urllib.request
import urllib.error

PROJECT = "jdwsoxgrcdbyqyfpjyww"
BASE = "https://thumbnails.libretro.com/"
FOLDERS = {
    "fc": "Nintendo - Nintendo Entertainment System",
    "fds": "Nintendo - Family Computer Disk System",
    "gb": "Nintendo - Game Boy",
    "gbc": "Nintendo - Game Boy Color",
    "gba": "Nintendo - Game Boy Advance",
    "sfc": "Nintendo - Super Nintendo Entertainment System",
    "n64": "Nintendo - Nintendo 64",
    "vb": "Nintendo - Virtual Boy",
    "ds": "Nintendo - Nintendo DS",
    "3ds": "Nintendo - Nintendo 3DS",
    "gc": "Nintendo - GameCube",
    "wii": "Nintendo - Wii",
    "wiiu": "Nintendo - Wii U",
}
PRIORITY = ["gbc","vb","wii","3ds","wiiu"] + [p for p in FOLDERS if p not in {"gbc","vb","wii","3ds","wiiu"}]
# Only exact Japan-only region and benign technical suffixes can be auto-approved.
REGION = re.compile(r"\s+\(Japan\)(.*)\.png$", re.I)
BENIGN = re.compile(r"(?:\s+\((?:En|Ja|En,Ja|Ja,En|SGB Enhanced|GB Compatible|Rumble Version)\))*", re.I)
EXCLUDED = re.compile(r"\b(?:proto|prototype|beta|demo|sample|unl|aftermarket|virtual console|hack|pirate|translation|rev\s*\d+)\b", re.I)

def norm(s):
    return " ".join(unicodedata.normalize("NFKC", s or "").casefold().split())

def fuzzy_norm(s):
    return "".join(c for c in norm(s) if c.isalnum())

def strict_stem(file):
    m = REGION.search(file)
    if not m or not BENIGN.fullmatch(m.group(1)) or EXCLUDED.search(file):
        return None
    return file[:m.start()]

def loose_stem(file):
    return re.sub(r"\s*\([^)]*\).*|\.png$", "", file, flags=re.I)

def candidate_region(file):
    return bool(re.search(r"\([^)]*\bJapan\b[^)]*\)", file, re.I)) and not re.search(r"\b(?:proto|beta|demo|unl|aftermarket|hack|virtual console)\b", file, re.I)

def directory(platform):
    return BASE + urllib.parse.quote(FOLDERS[platform], safe="") + "/Named_Boxarts/"

class Links(html.parser.HTMLParser):
    def __init__(self):
        super().__init__()
        self.files = set()
    def handle_starttag(self, tag, attrs):
        if tag != "a":
            return
        href = dict(attrs).get("href", "")
        parsed = urllib.parse.urlsplit(href)
        if parsed.netloc or parsed.scheme or parsed.query or parsed.fragment:
            return
        file = urllib.parse.unquote(parsed.path)
        if "/" not in file and file.lower().endswith(".png"):
            self.files.add(file)

def request(url, body=None, token=None):
    headers = {"User-Agent":"NintendoArchiveCoverMatcher/1.0"}
    if token:
        headers.update({"Authorization":"Bearer "+token,"Content-Type":"application/json"})
    req = urllib.request.Request(url, data=body, headers=headers)
    return urllib.request.urlopen(req, timeout=45)

def index(platform):
    parser = Links()
    with request(directory(platform)) as r:
        parser.feed(r.read().decode("utf-8", errors="replace"))
    if not parser.files:
        raise ValueError("No PNG entries in index")
    return sorted(parser.files)

def sql(query):
    token = os.environ.get("SUPABASE_ACCESS_TOKEN")
    if not token:
        raise RuntimeError("SUPABASE_ACCESS_TOKEN is missing")
    url = "https://api.supabase.com/v1/projects/"+PROJECT+"/database/query"
    with request(url, json.dumps({"query":query}).encode(), token) as r:
        return json.load(r)

def quote(s):
    if s is None:
        return "NULL"
    return "'" + str(s).replace("'", "''") + "'"

def candidate(platform, file, score):
    return {"filename":file,"url":directory(platform)+urllib.parse.quote(file,safe=""),"similarity":round(score,3)}

try:
    import pykakasi
    KAKASI = pykakasi.kakasi()
except ImportError:
    KAKASI = None

def romanize(title):
    if not KAKASI:
        return ""
    return " ".join(x["hepburn"] for x in KAKASI.convert(title or ""))

def classify(game, files, aliases, title_counts):
    p, title = game["platform_id"], game["title_ja"]
    if not title:
        return "no_candidate", "missing_original_title", []
    pool = [f for f in files if candidate_region(f)]
    approved = aliases.get(p, {}).get(title)
    if approved and approved in files and strict_stem(approved) is not None:
        exact = [approved]
        why = "approved_bilingual_alias"
    else:
        # Do not treat localized English titles or transliteration as proof.
        exact = [f for f in pool if strict_stem(f) and norm(strict_stem(f)) == norm(title)]
        why = "exact_original_title_japan_only"
    if len(exact)==1 and title_counts[(p,norm(title))]==1:
        return "matched",why,[candidate(p,exact[0],1)]
    if exact:
        return "pending_review","duplicate_original_or_multiple_exact_candidates",[candidate(p,f,1) for f in exact[:10]]
    queries = {fuzzy_norm(x) for x in (title,game.get("title_en"),romanize(title)) if x}
    queries.discard("")
    ranking = []
    for f in pool:
        stem = fuzzy_norm(loose_stem(f))
        if not stem or not queries:
            continue
        score = max(difflib.SequenceMatcher(None,q,stem,autojunk=False).ratio() for q in queries)
        if score >= .65:
            ranking.append((score,f))
    ranking.sort(key=lambda x:(-x[0],x[1]))
    result = [candidate(p,f,s) for s,f in ranking[:5]]
    return ("pending_review","romanization_or_similarity_only",result) if result else ("no_candidate","no_reliable_filename_candidate",[])

def write_batch(rows):
    # No client writes; all matching is done through the management API.
    # Only current, still-empty Japanese entries may be changed.
    values = ",".join("(" + ",".join([
        quote(g["id"])+"::uuid",quote(g["platform_id"]),quote(g["title_ja"]),
        quote(status),quote(reason),quote(json.dumps(candidates,ensure_ascii=False))+"::jsonb",
        quote(candidates[0]["url"] if status=="matched" else None)
    ]) + ")" for g,status,reason,candidates in rows)
    query = f"""
WITH proposed(id,platform,title,status,reason,candidates,url) AS (VALUES {values}),
 eligible AS (
 SELECT p.* FROM proposed p JOIN public.games g ON g.id=p.id
 LEFT JOIN public.libretro_cover_matches m ON m.game_id=g.id
 WHERE g.platform_id=p.platform AND g.title_ja IS NOT DISTINCT FROM p.title
 AND g.japan_released IS TRUE AND nullif(btrim(g.cover_url),'') IS NULL
 AND coalesce(m.status,'unscanned') NOT IN ('matched','rejected')
 ), safe AS (
 SELECT e.*, CASE WHEN e.status='matched' AND (
 EXISTS(SELECT 1 FROM public.games g WHERE g.id<>e.id
 AND (g.cover_url=e.url OR (g.platform_id=e.platform AND g.title_ja=e.title)))
 OR (SELECT count(*) FROM eligible x WHERE x.url=e.url)>1
 ) THEN 'pending_review' ELSE e.status END AS final_status FROM eligible e
 ), updated AS (
 UPDATE public.games g SET cover_url=s.url,
 source_urls=array(SELECT DISTINCT u FROM unnest(coalesce(g.source_urls,'{{}}'::text[])||ARRAY[s.url]) u),
 updated_at=now() FROM safe s WHERE g.id=s.id AND s.final_status='matched'
 AND nullif(btrim(g.cover_url),'') IS NULL RETURNING g.id
 )
 INSERT INTO public.libretro_cover_matches(game_id,status,reason,candidates,matched_url)
 SELECT s.id, s.final_status,
 CASE WHEN s.final_status<>s.status THEN 'duplicate_candidate_url_or_title' ELSE s.reason END,
 s.candidates, CASE WHEN s.final_status='matched' THEN s.url END
 FROM safe s WHERE s.final_status<>'matched' OR s.id IN (SELECT id FROM updated)
 ON CONFLICT(game_id) DO UPDATE SET status=excluded.status,reason=excluded.reason,
 candidates=excluded.candidates,matched_url=excluded.matched_url,updated_at=now()
 WHERE public.libretro_cover_matches.status NOT IN ('matched','rejected')
 AND NOT (public.libretro_cover_matches.status='pending_review'
 AND jsonb_array_length(public.libretro_cover_matches.candidates)>0
 AND excluded.status<>'matched')
 RETURNING status;
"""
    return sql(query)

def self_test():
    game={"id":"1","platform_id":"gbc","title_ja":"Tetris DX","title_en":None}
    counts=collections.Counter({("gbc",norm(game["title_ja"])):1})
    assert classify(game,["Tetris DX (Japan).png"],{},counts)[0]=="matched"
    for f in ["Tetris DX (USA).png","Tetris DX (Japan, USA).png","Tetris DX (Japan) (Proto).png","Tetris DX (Japan) (Rev 1).png","Tetris DX 2 (Japan).png"]:
        assert classify(game,[f],{},counts)[0]!="matched",f
    counts[("gbc",norm(game["title_ja"]))]=2
    assert classify(game,["Tetris DX (Japan).png"],{},counts)[0]=="pending_review"
    assert strict_stem("Pokemon Pinball (Japan) (Rumble Version) (SGB Enhanced) (GB Compatible).png")=="Pokemon Pinball"
    print("Offline tests passed")

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--apply",action="store_true")
    ap.add_argument("--platform",nargs="+",choices=FOLDERS,default=PRIORITY)
    ap.add_argument("--aliases")
    ap.add_argument("--self-test",action="store_true")
    ap.add_argument("--report",default="libretro-match-report.json")
    args=ap.parse_args()
    if args.self_test:
        self_test()
        return
    if not KAKASI:
        print("Optional pykakasi not installed: Japanese romanization suggestions disabled",file=sys.stderr)
    aliases=json.load(open(args.aliases,encoding="utf-8")) if args.aliases else {}
    rows=sql("""SELECT g.id::text,g.catalog_key,g.platform_id,g.title_ja,g.title_en,g.cover_url,
    coalesce(m.status,'unscanned') AS status FROM public.games g
    LEFT JOIN public.libretro_cover_matches m ON m.game_id=g.id
    WHERE g.japan_released IS TRUE ORDER BY g.platform_id,g.catalog_key""")
    title_counts=collections.Counter((g["platform_id"],norm(g["title_ja"])) for g in rows)
    used={g["cover_url"] for g in rows if g["cover_url"]}
    results=[]
    for p in dict.fromkeys(args.platform):
        games=[g for g in rows if g["platform_id"]==p and not (g["cover_url"] or "").strip() and g["status"] not in {"matched","rejected"}]
        if not games:
            continue
        try:
            files=index(p)
        except (OSError,ValueError) as ex:
            results.extend((g,"source_unavailable",str(ex),[]) for g in games)
            continue
        for g in games:
            status,reason,candidates=classify(g,files,aliases,title_counts)
            results.append((g,status,reason,candidates))
    claimed=collections.Counter(c[0]["url"] for _,s,_,c in results if s=="matched")
    results=[(g,"pending_review","candidate_url_collision",c) if s=="matched" and (claimed[c[0]["url"]]>1 or c[0]["url"] in used) else (g,s,r,c) for g,s,r,c in results]
    # Check actual PNG signature before automatic writes, not just the directory listing.
    verified=[]
    for g,s,r,c in results:
        if s=="matched":
            try:
                with request(c[0]["url"]) as response:
                    if response.read(8)!=bytes.fromhex("89504e470d0a1a0a"):
                        raise ValueError("Invalid PNG signature")
            except (OSError,ValueError) as ex:
                s,r="pending_review","image_verification_failed: "+str(ex)
        verified.append((g,s,r,c))
    results=verified
    report=[{"game_id":g["id"],"catalog_key":g["catalog_key"],"platform":g["platform_id"],"title_ja":g["title_ja"],"status":s,"reason":r,"candidates":c} for g,s,r,c in results]
    with open(args.report,"w",encoding="utf-8") as f:
        json.dump(report,f,ensure_ascii=False,indent=2)
    print("Planned:",dict(collections.Counter(s for _,s,_,_ in results)))
    if args.apply:
        actual=collections.Counter()
        for i in range(0,len(results),100):
            actual.update(x["status"] for x in write_batch(results[i:i+100]))
        print("Database results:",dict(actual))
    else:
        print("Dry run only. No database changes.")
if __name__=="__main__":
    main()
