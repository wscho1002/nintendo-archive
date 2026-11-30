import concurrent.futures as cf, hashlib, io, json, re, unicodedata, urllib.parse, urllib.request
from pathlib import Path
from collections import Counter
from bs4 import BeautifulSoup
from PIL import Image, ImageStat
ROOT=Path(__file__).resolve().parents[1]
data=json.loads((ROOT/'data/last-27-cover-candidates.json').read_text())
games={g['key']:g for g in json.loads((ROOT/'data/last-75-cover-input.json').read_text())}
def norm(s):return ''.join(c for c in unicodedata.normalize('NFKC',str(s or '')).casefold() if c.isalnum())
def get(u,limit=12000000):
    if not u.startswith('https://'):raise ValueError('not https')
    with urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'Mozilla/5.0','Accept':'*/*'}),timeout=12) as f:
        b=f.read(limit+1)
        if len(b)>limit:raise ValueError('oversize')
        return b
def verify(u):
    try:
        with Image.open(io.BytesIO(get(u))) as im:
            im.load();w,h=im.size
            if min(w,h)<80 or (w,h)==(300,171) or w*h>20000000:return None
            rgb=im.convert('RGB').resize((64,64))
            if max(ImageStat.Stat(rgb).stddev)<8:return None
            return dict(w=w,h=h,sha=hashlib.sha256(rgb.tobytes()).hexdigest())
    except Exception:return None
def extract(page,terms,key):
    try:s=BeautifulSoup(get(page),'html.parser')
    except Exception:return []
    out=[]
    for im in s.find_all('img'):
        alt=norm(im.get('alt',''));src=str(im.get('src',''));path=src.lower()
        if not alt and not src:continue
        if any(x in alt for x in ('準備中','画像なし','noimage')):continue
        exact=any(norm(t) in alt for t in terms)
        if key=='wiiu-jp-core-dl-002-0005':
            exact=exact or ('logo' in path and not any(x in path for x in ('nintendo','header','footer','common')))
        if key=='wiiu-jp-bayonetta-bundled':
            exact=exact and not ('ベヨネッタ2' in alt or '7700' in alt)
        if key=='gc-list-0152':
            exact=exact or ('pacman' in path and any(x in path for x in ('logo','disk','disc','title')))
        if not exact:continue
        for k in ('data-src','data-original','src'):
            raw=im.get(k)
            if isinstance(raw,str):
                u=urllib.parse.urljoin(page,raw)
                if u.startswith('https://') and not re.search(r'no.image|noimage|placeholder|loading|blank|spacer',u,re.I):out.append(u)
    # Exact single-product catalogue page: main og:image is an acceptable candidate.
    if key in ('ds-list-1293','gc-list-0040','gc-list-0131','ds-list-0230') and ('suruga-ya.jp/' in page or 'gavas.jp/products/detail' in page or 'consoledictionary.com/games/' in page):
        t=norm(s.title.get_text(' ',strip=True) if s.title else '')
        if all(norm(x) in t for x in terms):
            m=s.find('meta',property='og:image')
            if m and m.get('content'):out.append(urllib.parse.urljoin(page,m['content']))
    return list(dict.fromkeys(out))
extra={'ds-list-0230':['https://consoledictionary.com/games/28361'],
'ds-list-1293':['https://www.suruga-ya.jp/kaitori/kaitori_detail/176001598','https://ds.soft-db.net/genre/slg/slg14.html','https://www.4gamer.net/games/086/G008612/'],
'gc-list-0131':['https://www.gavas.jp/products/detail.php?product_id=3960']}
candidates={}
for d in data['ds']:candidates[d['key']]=[d]
for d in data['pages']:
    arr=[]
    for page in d['pages']+extra.get(d['key'],[]):
        for u in extract(page,d['terms'],d['key']):arr.append(dict(key=d['key'],url=u,source=page,kind=d['kind']))
    candidates[d['key']]=arr
np={'sfc-list-1417':'Super Punch-Out!! (Japan) (NP).png','sfc-list-1423':'Dr. Mario (Japan) (En) (NP).png','sfc-list-1439':'Columns (Japan) (NP).png'}
for k,f in np.items():
    u='https://raw.githubusercontent.com/libretro-thumbnails/Nintendo_-_Super_Nintendo_Entertainment_System/master/Named_Titles/'+urllib.parse.quote(f)
    candidates[k]=[dict(key=k,url=u,source='https://github.com/libretro-thumbnails/Nintendo_-_Super_Nintendo_Entertainment_System/blob/master/Named_Titles/'+urllib.parse.quote(f),kind='Nintendo Power title screen; no individual retail box')]
def run(k):
    for d in candidates[k]:
        a=verify(d['url'])
        if a:return dict(**d,**a,status='added',title=games[k]['title'])
    return dict(key=k,title=games[k]['title'],status='missing',candidates=len(candidates[k]))
with cf.ThreadPoolExecutor(max_workers=8) as pool:results=list(pool.map(run,candidates))
count=Counter(r['sha'] for r in results if 'sha' in r)
for r in results:
    if 'sha' in r and count[r['sha']]>1:r['status']='duplicate_review'
print('FINAL27_AUDIT',json.dumps(Counter(r['status'] for r in results)),flush=True)
for r in results:print('FINAL27_RESULT',json.dumps(r,ensure_ascii=False,separators=(',',':')),flush=True)
(ROOT/'final27-results.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
