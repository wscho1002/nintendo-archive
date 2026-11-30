import concurrent.futures as cf, hashlib, io, json, re, unicodedata, urllib.parse, urllib.request
from pathlib import Path
from collections import defaultdict, Counter
from bs4 import BeautifulSoup
from PIL import Image, ImageStat
ROOT=Path(__file__).resolve().parents[1]
games=json.loads((ROOT/'data/last-75-cover-input.json').read_text())
def norm(s): return ''.join(c for c in unicodedata.normalize('NFKC',str(s or '')).casefold() if c.isalnum())
def get(url,limit=12_000_000,timeout=14):
    if urllib.parse.urlsplit(url).scheme!='https':raise ValueError('not https')
    with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0 NintendoArchive catalog audit','Accept':'*/*'}),timeout=timeout) as f:
        b=f.read(limit+1)
        if len(b)>limit:raise ValueError('oversize')
        return b
def html(u):return BeautifulSoup(get(u),'html.parser')
def valid(u):
    try:
        with Image.open(io.BytesIO(get(u))) as im:
            im.load();w,h=im.size
            if min(w,h)<80 or (w,h)==(300,171) or w*h>20_000_000:return None
            a=im.convert('RGB').resize((64,64))
            if max(ImageStat.Stat(a).stddev)<8:return None
            return dict(w=w,h=h,sha=hashlib.sha256(a.tobytes()).hexdigest())
    except Exception:return None
def urls(im,page):
    for k in ('data-src','data-lazy-src','data-original','src'):
        u=im.get(k)
        if isinstance(u,str):
            u=urllib.parse.urljoin(page,u)
            if u.startswith('https://') and not re.search(r'placeholder|loading|no.image|noimage|blank|spacer|avatar|nowprinting|no_photo',u,re.I):yield u
def exact_alt(im,title):
    a=norm(im.get('alt',''));t=norm(title)
    for x in ('NintendoDS','ニンテンドーDS','Nintendo DS','Wii U','Wii','ゲームキューブ','スーパーファミコン'):
        a=a.removeprefix(norm(x))
    for x in ('のパッケージ画像','のパッケージ','パッケージ画像','パッケージ','箱絵','の画像','画像','boxart','package'):
        a=a.removesuffix(norm(x))
    return a==t
ds={norm(g['title']):g for g in games if g['platform']=='ds'}
by=defaultdict(list); detail=defaultdict(list)
def maru(n):
    page='https://maru-chang.com/gamedb/gamelist.php/DScard/'+str(n)
    try:s=html(page)
    except Exception:return []
    out=[]
    for im in s.find_all('img'):
        a=norm(im.get('alt','')).removeprefix('nintendods').removeprefix('ニンテンドーds')
        if a not in ds:continue
        g=ds[a];tr=im.find_parent('tr');code=None
        if tr:
            m=re.search(r'NTR[\s\-–]*([A-Z0-9]{4})',tr.get_text(' ',strip=True))
            if m:code=m.group(1)
            else:
                nxt=tr.find_next_sibling('tr')
                if nxt:
                    m=re.search(r'NTR[\s\-–]*([A-Z0-9]{4})',nxt.get_text(' ',strip=True))
                    if m:code=m.group(1)
        for u in urls(im,page):out.append((g['key'],u,page,'exact DS title on Japanese catalog'))
        if code and code.endswith('J'):
            out.append((g['key'],None,'https://www.nintendo.co.jp/ds/software/'+code.lower()+'/index.html','official'))
    return out
def bm_index(platform):
    slug={'ds':'ds','gc':'ngc','sfc':'snes','wii':'wii'}[platform];page='https://retrogamebm.com/console/'+slug+'/'
    try:s=html(page)
    except Exception:return []
    wanted={norm(g['title']):g for g in games if g['platform']==platform}
    out=[]
    for tr in s.select('tr'):
        for a in tr.find_all('a',href=True):
            t=norm(a.get_text(' ',strip=True))
            if t not in wanted:continue
            g=wanted[t];url=urllib.parse.urljoin(page,a['href'])
            out.append((g['key'],url))
    return out
with cf.ThreadPoolExecutor(max_workers=5) as pool:
    for result in pool.map(maru,range(1,39)):
        for k,u,s,kind in result:
            if u:by[k].append((u,s,kind))
            else:detail[k].append((s,kind))
    for result in pool.map(bm_index,['ds','gc','sfc','wii']):
        for k,u in result:detail[k].append((u,'bm'))
print('INDEXED',len(by),len(detail),flush=True)
manual={
'wii-jp-early-0085':['https://www.nintendo.co.jp/wii/software/rz5j/index.html'],
'wiiu-jp-core-dl-002-0002':['https://www.nintendo.co.jp/wiiu/aa9j/index.html','https://games.asobulo.com/games/art-academy-sketchpad'],
'wiiu-jp-core-dl-002-0005':['https://www.nintendo.co.jp/wiiu/wmgj/famicomremix2/index.html'],
'wiiu-jp-bayonetta-bundled':['https://www.nintendo.co.jp/wiiu/aquj/products/index.html'],
'ds-list-0808':['https://www.nintendo.co.jp/ds/software/yxaj/index.html'],
'ds-list-1079':['https://www.nintendo.co.jp/ds/software/cxzj/index.html']}
# Nintendo Power releases lack individual retail boxes. Use a title image only if the
# repository has an exact regional filename, and keep its classification explicit.
np_alias={'sfc-list-1417':['Super Punch-Out!! (Japan) (NP).png','Super Punch-Out!! (Japan).png'],
'sfc-list-1423':['Dr. Mario (Japan) (NP).png','Dr. Mario (Japan).png'],
'sfc-list-1428':['Derby Stallion 98 (Japan) (NP).png','Derby Stallion 98 (Japan).png'],
'sfc-list-1439':['Columns (Japan) (NP).png','Columns (Japan).png']}
def check(g):
    k=g['key'];t=norm(g['title']);p=g['platform'];c=list(by[k]);pages=list(dict.fromkeys(detail[k]+[(s,'manual') for s in manual.get(k,[])]))
    for page,kind in pages[:5]:
        try:s=html(page)
        except Exception:continue
        heading=' '.join(x.get_text(' ',strip=True) for x in s.select('h1,h2')[:5]);pt=norm((s.title.get_text(' ',strip=True) if s.title else '')+' '+heading)
        match=t in pt
        for im in s.find_all('img'):
            alt=norm(im.get('alt',''));src=str(im.get('src',''))
            if '準備中' in alt or '画像なし' in alt:continue
            if exact_alt(im,g['title']) or (match and (t in alt and any(x in alt for x in ('パッケージ','箱絵','boxart','package')))):
                for u in urls(im,page):c.append((u,page,'exact game image on Japanese title page'))
            elif match and kind in ('official','manual') and ('パッケージ画像' in alt or 'パッケージ'==alt) and not (g['title'].startswith('得点力学習') or 'ベヨネッタ' in g['title']):
                for u in urls(im,page):c.append((u,page,'official product image'))
            elif p=='wiiu' and k!='wiiu-jp-bayonetta-bundled' and match and (exact_alt(im,g['title']) or ('logo' in src.lower() and not re.search('nintendo|footer|header',src,re.I))):
                for u in urls(im,page):c.append((u,page,'official digital artwork or title logo'))
    if k in np_alias:
        for f in np_alias[k]:
            u='https://raw.githubusercontent.com/libretro-thumbnails/Nintendo_-_Super_Nintendo_Entertainment_System/master/Named_Titles/'+urllib.parse.quote(f)
            c.append((u,'https://github.com/libretro-thumbnails/Nintendo_-_Super_Nintendo_Entertainment_System','matching Japanese Nintendo Power title screen'))
    seen=set()
    for u,source,kind in c:
        if u in seen:continue
        seen.add(u);a=valid(u)
        if a:return dict(key=k,title=g['title'],status='added',url=u,source=source,kind=kind,**a)
    return dict(key=k,title=g['title'],status='missing',candidate_count=len(c),pages=[x[0] for x in pages][:5])
with cf.ThreadPoolExecutor(max_workers=8) as pool:results=list(pool.map(check,games))
counts=Counter(x.get('sha') for x in results if x.get('sha'))
for x in results:
    if x.get('sha') and counts[x['sha']]>1:x['status']='duplicate_review'
print('LAST_AUDIT',json.dumps(Counter(x['status'] for x in results)),flush=True)
for x in results:print('LAST_RESULT',json.dumps(x,ensure_ascii=False,separators=(',',':')),flush=True)
(ROOT/'last-cover-results.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
