import urllib.request, urllib.parse, re, json, io, hashlib
from pathlib import Path
from bs4 import BeautifulSoup
from PIL import Image, ImageStat
def get(u):
    with urllib.request.urlopen(urllib.request.Request(u,headers={'User-Agent':'Mozilla/5.0'}),timeout=12) as f:return f.read(12000000)
def verified(u):
    try:
        with Image.open(io.BytesIO(get(u))) as im:
            im.load();w,h=im.size
            if min(w,h)<80 or (w,h)==(300,171) or w*h>20000000:return None
            rgb=im.convert('RGB').resize((64,64))
            if max(ImageStat.Stat(rgb).stddev)<8:return None
            return dict(w=w,h=h,sha=hashlib.sha256(rgb.tobytes()).hexdigest())
    except Exception:return None
def find(page,patterns):
    try:s=BeautifulSoup(get(page),'html.parser')
    except Exception:return []
    out=[]
    for im in s.find_all('img'):
        desc=' '.join(str(im.get(k,'')) for k in ('alt','title','src'))
        if not any(re.search(p,desc,re.I) for p in patterns):continue
        for k in ('data-src','src','data-original'):
            if im.get(k):out.append(urllib.parse.urljoin(page,im[k]))
    return list(dict.fromkeys(out))
def item(key,choices):
    for u,s,kind in choices:
        if not u.startswith('https://'):continue
        v=verified(u)
        if v:return dict(key=key,url=u,source=s,kind=kind,**v,status='added')
    return dict(key=key,status='missing')
def paths(page,patterns,kind):return [(u,page,kind) for u in find(page,patterns)]
a='https://www.suruga-ya.jp/kaitori/kaitori_detail/176001598'
b='https://www.suruga-ya.jp/kaitori/kaitori_detail/157000043'
c='https://gamesdb.launchbox-app.com/games/details/9459-ufc-throwdown'
d='https://gamefaqs.gamespot.com/gamecube/556048-ultimate-fighting-championship-throwdown/boxes/7218'
e='https://gamesdb.launchbox-app.com/games/images/23563-bayonetta'
f='https://www.nintendo.co.jp/wiiu/aquj/sp/products/index.html'
g='https://ds.soft-db.net/genre/slg/slg14.html'
results=[
item('ds-list-1293',paths(a,[r'Petz\s*Dogz.*2980',r'176001598'],'Japanese 2980 edition package')+[(f'https://cdn.suruga-ya.jp/database/pics_webp/game/176001598.jpg.webp',a,'Japanese 2980 edition package'),('https://cdn.suruga-ya.jp/database/pics/game/176001598.jpg',a,'Japanese 2980 edition package')]+paths(g,[r'カジュアルシリーズ2980\s*Petz\s*Dogz'],'Japanese 2980 edition package')),
item('gc-list-0040',paths(c,[r'Box\s*-\s*Front\s*\(Japan\)'],'Japanese box front')+paths(d,[r'UFC 2 Tapout Final Spec'],'Japanese box front')+paths(b,[r'157000043',r'UFC2.*ファイナルスペック'],'Japanese package')+[(f'https://cdn.suruga-ya.jp/database/pics_webp/game/157000043.jpg.webp',b,'Japanese package'),('https://cdn.suruga-ya.jp/database/pics/game/157000043.jpg',b,'Japanese package')]),
item('wiiu-jp-bayonetta-bundled',paths(e,[r'Screenshot\s*-\s*Game Title'],'Wii U original game title screen')+paths(f,[r'ベヨネッタの原点をWii Uで',r'前作.*ベヨネッタ.*付属'],'official original game promotional image'))]
for r in results:print('LAST3_RESULT',json.dumps(r,ensure_ascii=False,separators=(',',':')),flush=True)
Path('last3-results.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
