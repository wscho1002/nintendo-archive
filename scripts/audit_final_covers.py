import concurrent.futures as cf, hashlib, io, json, re, unicodedata, urllib.parse, urllib.request
from pathlib import Path
from collections import defaultdict, Counter
from bs4 import BeautifulSoup
from PIL import Image, ImageStat
ROOT=Path(__file__).resolve().parents[1]
GAMES=json.loads((ROOT/'data/final-cover-audit-input-20261130.json').read_text())
def norm(s): return ''.join(c for c in unicodedata.normalize('NFKC',str(s or '')).casefold() if c.isalnum())
def get(url,limit=8_000_000,timeout=10):
    if urllib.parse.urlsplit(url).scheme!='https': raise ValueError('not https')
    with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0 NintendoArchive catalog check','Accept':'*/*'}),timeout=timeout) as f:
        b=f.read(limit+1)
        if len(b)>limit: raise ValueError('oversize')
        return b
def html(url): return BeautifulSoup(get(url,4_000_000),'html.parser')
def valid(url):
    try:
        with Image.open(io.BytesIO(get(url))) as im:
            im.load();w,h=im.size
            if min(w,h)<80 or (w,h)==(300,171) or w*h>20_000_000: return None
            rgb=im.convert('RGB').resize((64,64))
            if max(ImageStat.Stat(rgb).stddev)<8:return None
            return dict(w=w,h=h,sha=hashlib.sha256(rgb.tobytes()).hexdigest())
    except Exception: return None
def image_urls(img,source):
    for k in ('data-src','data-lazy-src','data-original','src'):
        u=img.get(k)
        if isinstance(u,str):
            u=urllib.parse.urljoin(source,u)
            if u.startswith('https://') and not re.search(r'placeholder|loading|no.image|noimage|blank|spacer|avatar',u,re.I):yield u
def index(platform):
    page='https://retrogamebm.com/console/'+{'fc':'nes','gb':'gb','ds':'ds','sfc':'snes','gc':'ngc','wii':'wii'}[platform]+'/'
    by=defaultdict(list)
    try:
        s=html(page)
        for tr in s.select('tr'):
            a=tr.find('a',href=True)
            if not a:continue
            d=re.search(r'(\d{4})年\s*(\d{1,2})月\s*(\d{1,2})日',tr.get_text(' ',strip=True))
            if d:
                date='%04d-%02d-%02d'%tuple(map(int,d.groups()))
                by[(norm(a.get_text(' ',strip=True)),date)].append(urllib.parse.urljoin(page,a['href']))
    except Exception as e: print('INDEX_ERROR',platform,str(e)[:150],flush=True)
    print('INDEX_COUNT',platform,len(by),flush=True);return by
def package_candidates(page,g,kind):
    try:s=html(page)
    except Exception:return []
    t=norm(g['title'])
    headings=[norm(x.get_text(' ',strip=True)) for x in s.select('h1')]
    if not any(t in h for h in headings): return []
    result=[]
    for im in s.find_all('img'):
        alt=norm(im.get('alt',''))
        if t not in alt:continue
        if not any(norm(x) in alt for x in ('パッケージ','箱絵','package','boxart')): continue
        for u in image_urls(im,page):result.append((u,page,kind))
    return list(dict.fromkeys(result))
fcids={'fc-mario-bros':6}
idx={k:index(k) for k in ('fc','gb','ds','sfc','gc','wii')}
remaining={g['key']:g for g in json.loads((ROOT/'data/cover-audit-remaining-20261130-r2.json').read_text())}
# Fallbacks only from exact existing repository paths, after Japanese source checks.
aliases={
'fc-mario-bros':'Mario Bros. (1983-09-09)(Nintendo)(JP-US).png',
'fc-list-0010':'Tennis (1984-01-14)(Nintendo)(JP-US).png',
'fc-list-0011':'Pinball (1984-02-02)(Nintendo)(JP-US).png',
'fc-list-0013':'Duck Hunt (1984-04-21)(Nintendo).png',
'fc-list-0015':"Hogan's Alley (1984-06-12)(Nintendo).png",
'fc-list-0017':'Donkey Kong 3 (1984-07-04)(Nintendo).png',
'fc-list-0026':'Urban Champion (1984-11-14)(Nintendo).png',
'fc-list-0028':'Clu Clu Land (1984-11-22)(Nintendo).png',
'fc-list-0029':'Excitebike (1984-11-30)(Nintendo)(JP-US).png',
'fc-list-0037':'Soccer (1985-04-01)(Nintendo)(JP-US).png',
'fc-list-0046':'Wrecking Crew (1985-06-18)(Nintendo).png',
'fc-list-0066':'Super Mario Bros. (1985-09-13)(Nintendo)(JP-US).png',
'fc-list-0075':'Mach Rider (1985-11-21)(Nintendo)(JP-US).png',
'fc-list-0088':'1942 (1985-12-11)(Capcom)(JP-US).png',
'fc-list-0276':'Star Wars (1987-12-04)(Namco)(JP).png',
'fc-list-0442':'Airwolf (1988-12-24)(Kyugo Boueki)(JP).png',
'fc-list-0860':'Star Wars (1991-11-15)(Victor Ongaku Sangyou)(JP).png',
'fc-list-1008':'Casino Derby (1993-03-19)(Yonezawa)(JP).png',
'gb-list-0001':'Super Mario Land (World).png','gb-list-0002':'Baseball (World).png','gb-list-0004':'Alleyway (World).png',
'gb-list-0005':'Tennis (World).png','gb-list-0011':'Hyper Lode Runner (World) (Rev 1).png','gb-list-0016':'Golf (World).png',
'gb-list-0029':'SolarStriker (World).png','gb-list-0043':'QIX (World).png','gb-list-0056':"Lock n' Chase (World).png",
'gb-list-0071':'Dr. Mario (World).png','gb-list-0088':'Side Pocket (World).png','gb-list-0107':'F-1 Race (World).png',
'gb-list-0150':'BurgerTime Deluxe (World).png','gb-list-0159':'Loopz (World).png','gb-list-0200':'Hatris (Japan, USA) (En).png',
'gb-list-0452':'Wario Land - Super Mario Land 3 (World).png','gb-list-0467':'Lucle (Japan, Europe) (En).png',
'gb-list-0486':'Donkey Kong (Japan, USA) (En) (SGB Enhanced).png',
'gbc-np-mario-deluxe':'Super Mario Bros. Deluxe (Japan) (NP).png'}
repos={'fc':'Nintendo_-_Nintendo_Entertainment_System','gb':'Nintendo_-_Game_Boy','gbc':'Nintendo_-_Game_Boy_Color'}
def check(g):
    old=g['url'];k=g['key'];p=g['platform'];attempts=[]
    if old and k not in ('fc-list-0016','fc-list-0034'):
        a=valid(old)
        if a:return dict(key=k,status='ok',**a)
        attempts.append(old)
        if old.startswith('https://thumbnails.libretro.com/'):
            parts=old.split('/',4)
            if len(parts)==5:
                system=urllib.parse.unquote(parts[3]).replace(' ','_')
                u='https://raw.githubusercontent.com/libretro-thumbnails/'+system+'/master/'+parts[4]
                a=valid(u)
                if a:return dict(key=k,status='replacement',old=old,url=u,source='https://github.com/libretro-thumbnails/'+system,kind='same file alternate host',**a)
    candidates=[]
    if p=='fc':
        m=re.fullmatch(r'fc-list-(\d+)',k)
        n=fcids.get(k) or (int(m.group(1)) if m else None)
        if n:candidates+=package_candidates('https://fc.game-kit.net/fc-db/fc-d/?fc-id='+str(n),g,'Japanese package')
    for page in idx.get(p,{}).get((norm(g['title']),g['release']),[])[:1]:
        candidates+=package_candidates(page,g,'Japanese package')
    if k=='gb-list-0137':
        page='https://www.game-boy-database.com/game-01110-3092-JPN.html'
        try:
            s=html(page)
            for im in s.find_all('img'):
                alt=norm(im.get('alt',''))
                if 'gremlins2' in alt and ('frontofthebox' in alt or 'frontbox' in alt):
                    for u in image_urls(im,page): candidates.append((u,page,'Japanese box front'))
        except Exception:pass
        page='https://consoledictionary.com/games/9805'
        try:
            s=html(page)
            for im in s.find_all('img'):
                if norm(g['title'])==norm(im.get('alt','')):
                    for u in image_urls(im,page):candidates.append((u,page,'Japanese game image; package not independently confirmed'))
        except Exception:pass
    # Existing exact GameTDB identifiers only, not DS codes without title confirmation.
    for c in remaining.get(k,{}).get('candidates',[]):
        if not c.get('requiresTitle') and c.get('kind')=='package':
            candidates.append((c['url'],c['source'],'matched Japanese GameTDB ID'))
    if k in aliases:
        filename=aliases[k];repo=repos[p]
        u='https://raw.githubusercontent.com/libretro-thumbnails/'+repo+'/master/Named_Boxarts/'+urllib.parse.quote(filename)
        candidates.append((u,'https://github.com/libretro-thumbnails/'+repo+'/blob/master/Named_Boxarts/'+urllib.parse.quote(filename),'matching release; regional artwork not confirmed'))
    for u,s,kind in candidates:
        if u in attempts:continue
        a=valid(u)
        if a:return dict(key=k,status='replacement' if old else 'added',old=old,url=u,source=s,kind=kind,**a)
    return dict(key=k,status='failed' if old else 'missing',title=g['title'])
with cf.ThreadPoolExecutor(max_workers=10) as pool:results=list(pool.map(check,GAMES))
# Do not use duplicate images for different titles among new matches.
counts=Counter(r['sha'] for r in results if r.get('sha'))
for r in results:
    if r['status'] in ('added','replacement') and counts[r['sha']]>1:r['status']='duplicate_review'
print('FINAL_AUDIT',json.dumps(Counter(r['status'] for r in results)),flush=True)
for r in results:
    if r['status']!='ok':print('FINAL_RESULT',json.dumps(r,ensure_ascii=False,separators=(',',':')),flush=True)
(ROOT/'final-cover-audit-results.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
