"""Validate public catalog image candidates, never touch the live DB or private records."""
import concurrent.futures as cf
import hashlib, io, json, re, unicodedata, urllib.request, urllib.parse
from collections import Counter, defaultdict
from html.parser import HTMLParser
from pathlib import Path
from PIL import Image, ImageStat

ROOT=Path(__file__).resolve().parent.parent
MANIFEST=ROOT/"data/cover-audit-remaining-20261130.json"
GAMES=json.loads(MANIFEST.read_text(encoding="utf-8"))
ALLOWED={"art.gametdb.com","www.gametdb.com","www.nintendo.com","www.nintendo.co.jp","img-eshop.cdn.nintendo.net","assets.nintendo.com","raw.githubusercontent.com"}
META="https://raw.githubusercontent.com/ch0c01dxyz/nsw-titledb/master/JP.ja.json"

def request(url,limit=5_000_000,timeout=12):
    u=urllib.parse.urlsplit(url)
    if u.scheme!="https" or u.hostname not in ALLOWED: raise ValueError("unapproved source")
    req=urllib.request.Request(url,headers={"User-Agent":"NintendoArchive public catalog image audit/1.0","Accept":"*/*"})
    with urllib.request.urlopen(req,timeout=timeout) as f:
        final=urllib.parse.urlsplit(f.geturl())
        if final.scheme!="https" or final.hostname not in ALLOWED: raise ValueError("unapproved redirect")
        b=f.read(limit+1)
        if len(b)>limit: raise ValueError("response too large")
        return b

def norm(s):
    return "".join(c for c in unicodedata.normalize("NFKC",str(s or "")).casefold() if c.isalnum())

def date(s): return re.sub(r"[^0-9]","",str(s or ""))[:8]

class Images(HTMLParser):
    def __init__(self): super().__init__(); self.urls=[]
    def handle_starttag(self,tag,attrs):
        if tag!="img": return
        d=dict(attrs)
        for k in ("src","data-src"):
            if d.get(k): self.urls.append(d[k])

def official_candidates(g):
    out=[]
    for page in g.get("official",[]):
        try:
            parser=Images();parser.feed(request(page,1_500_000).decode("utf-8","replace"))
            digital=g["format"]=="다운로드"
            paths=set()
            for raw in parser.urls:
                u=urllib.parse.urljoin(page,raw);p=urllib.parse.urlsplit(u)
                if p.hostname not in ALLOWED: continue
                pattern=r"(?:^|/)(?:software_)?img_+download\.(?:png|jpe?g|webp)$" if digital else r"(?:^|/)(?:software_)?img_+package\.(?:png|jpe?g|webp)$"
                if re.search(pattern,p.path,re.I): paths.add(u)
            if len(paths)==1: out.append({"url":next(iter(paths)),"source":page,"kind":"digital_art" if digital else "package","match":"exact official product page"})
        except Exception as e: print("OFFICIAL_UNAVAILABLE",g["key"],type(e).__name__)
    return out

def switch_candidates():
    out=defaultdict(list)
    try:
        data=json.loads(request(META,100_000_000,90))
        records=list(data.values()) if isinstance(data,dict) else data
        by=defaultdict(list)
        for r in records:
            if not isinstance(r,dict) or not r.get("name") or r.get("isDemo") or r.get("isDLC"): continue
            by[norm(r["name"])].append(r)
        for g in GAMES:
            if g["platform"]!="switch": continue
            rows=by.get(norm(g["title"]),[])
            # Match a dated base release, avoiding DLC/demos, editions and duplicate records.
            same=[r for r in rows if date(r.get("releaseDate"))==date(g.get("release"))]
            if same: rows=same
            elif len(rows)!=1 or (rows and date(rows[0].get("releaseDate")) and date(rows[0].get("releaseDate"))!=date(g.get("release"))): continue
            digital=g["format"]=="다운로드"
            urls={r.get("iconUrl" if digital else "frontBoxArt") for r in rows}
            urls={u for u in urls if isinstance(u,str) and u.startswith("https://")}
            if len(urls)==1:
                out[g["key"]].append({"url":next(iter(urls)),"source":META,"kind":"digital_art" if digital else "package","match":"exact Japanese eShop title and release"})
    except Exception as e: print("SWITCH_METADATA_UNAVAILABLE",type(e).__name__,str(e)[:180])
    return out

def ds_titles():
    try:
        raw=request("https://www.gametdb.com/dstdb.txt?LANG=JA",5_000_000).decode("utf-8-sig","replace")
        return {m.group(1):norm(m.group(2)) for m in re.finditer(r"^([A-Z0-9]{4})\s*=\s*(.+)$",raw,re.M)}
    except Exception as e:
        print("DS_TITLE_INDEX_UNAVAILABLE",type(e).__name__);return {}

def valid_image(c):
    b=request(c["url"])
    with Image.open(io.BytesIO(b)) as im:
        im.load();w,h=im.size
        if w<80 or h<80 or (w,h)==(300,171) or w*h>20_000_000: raise ValueError("invalid dimensions")
        if c["kind"]=="package" and not 0.35<=w/h<=1.9: raise ValueError("invalid package aspect")
        sample=im.convert("RGB").resize((64,64))
        if max(ImageStat.Stat(sample).stddev)<8: raise ValueError("blank or nearly uniform")
    return w,h,hashlib.sha256(b).hexdigest()

switch=switch_candidates()
ds=ds_titles()
def validate(g):
    candidates=list(g.get("candidates",[]))+official_candidates(g)+switch.get(g["key"],[])
    for c in candidates:
        if c.get("requiresTitle"):
            code=c["source"].rsplit("/",1)[-1]
            if ds.get(code)!=norm(g["title"]): continue
        try:
            w,h,sha=valid_image(c)
            return dict(key=g["key"],platform=g["platform"],title=g["title"],width=w,height=h,sha256=sha,**c)
        except Exception: continue
    return None

with cf.ThreadPoolExecutor(max_workers=5) as pool:
    checked=list(pool.map(validate,GAMES))
results=[x for x in checked if x]
counts=Counter(x["sha256"] for x in results)
# Repeated identical image across distinct catalog records may be an error placeholder.
results=[x for x in results if counts[x["sha256"]]==1]
Path("cover-audit-results.json").write_text(json.dumps(results,ensure_ascii=False,indent=2),encoding="utf-8")
print("COVER_AUDIT_COUNT",len(results),"of",len(GAMES))
for x in results: print("COVER_RESULT",json.dumps(x,ensure_ascii=False,separators=(",",":")))
