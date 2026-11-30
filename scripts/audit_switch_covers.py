import asyncio, json, re, unicodedata, urllib.request, urllib.parse, io
from pathlib import Path
from PIL import Image, ImageStat
from playwright.async_api import async_playwright
ROOT=Path(__file__).resolve().parents[1]
games=json.loads((ROOT/'data/switch-cover-audit-input.json').read_text())
def norm(s): return ''.join(c for c in unicodedata.normalize('NFKC',str(s or '')).casefold() if c.isalnum())
def date(s): return re.sub(r'\D','',str(s or ''))[:8]
def request(url,limit=100_000_000):
    with urllib.request.urlopen(urllib.request.Request(url,headers={'User-Agent':'Mozilla/5.0'}),timeout=20) as f:
        b=f.read(limit+1)
        if len(b)>limit: raise ValueError('oversize')
        return b
def metadata():
    try:
        data=json.loads(request('https://raw.githubusercontent.com/ch0c01dxyz/nsw-titledb/master/JP.ja.json'))
        rows=data.values() if isinstance(data,dict) else data
        by={}
        for r in rows:
            if isinstance(r,dict) and r.get('name') and not r.get('isDemo') and not r.get('isDLC'):
                by.setdefault(norm(r['name']),[]).append(r)
        return by
    except Exception as e:
        print('METADATA_ERROR',str(e)[:200],flush=True);return {}
def candidates(g,meta):
    rows=meta.get(norm(g['title']),[])
    exact=[r for r in rows if date(r.get('releaseDate'))==date(g['release'])]
    if exact: rows=exact
    elif len(rows)!=1 or (rows and date(rows[0].get('releaseDate')) not in ('',date(g['release']))): return []
    result=[]
    for field in ('frontBoxArt','iconUrl','bannerUrl'):
        urls={r.get(field) for r in rows if isinstance(r.get(field),str) and r[field].startswith('https://img-eshop.cdn.nintendo.net/')}
        if len(urls)==1: result.extend(urls)
    return list(dict.fromkeys(result))
def pixels_ok(url):
    try:
        with Image.open(io.BytesIO(request(url,8_000_000))) as im:
            w,h=im.size
            if min(w,h)<80 or (w,h)==(300,171) or w*h>20_000_000: return False
            return max(ImageStat.Stat(im.convert('RGB').resize((64,64))).stddev)>=8
    except Exception: return False
async def main():
    meta=await asyncio.to_thread(metadata)
    async with async_playwright() as pw:
        browser=await pw.chromium.launch()
        page=await browser.new_page()
        await page.goto((ROOT/'switch-cover-check.html').as_uri())
        sem=asyncio.Semaphore(8)
        async def probe(url):
            return await page.evaluate("""u=>new Promise(resolve=>{const i=new Image();i.referrerPolicy='no-referrer';let done=false;const end=(ok,reason)=>{if(done)return;done=true;clearTimeout(t);i.onload=i.onerror=null;resolve({ok,reason,w:i.naturalWidth,h:i.naturalHeight});if(!ok)i.removeAttribute('src')};const t=setTimeout(()=>end(false,'timeout'),10000);i.onload=()=>end(i.naturalWidth>=80&&i.naturalHeight>=80&&!(i.naturalWidth===300&&i.naturalHeight===171),'dimensions');i.onerror=()=>end(false,'error');i.src=u})""",url)
        async def check(g):
            async with sem:
                sources=await page.evaluate('u=>ArchiveCore.imageSources(u)',g['url'])
                attempts=[]
                for url in sources:
                    r=await probe(url);attempts.append(dict(url=url,**r))
                    if r['ok']: return dict(key=g['key'],title=g['title'],status='ok',url=url,attempts=attempts)
                for url in candidates(g,meta):
                    if url in sources: continue
                    r=await probe(url);attempts.append(dict(url=url,**r))
                    if r['ok'] and await asyncio.to_thread(pixels_ok,url):
                        return dict(key=g['key'],title=g['title'],status='replacement',url=url,old=g['url'],attempts=attempts)
                return dict(key=g['key'],title=g['title'],status='failed',attempts=attempts)
        results=await asyncio.gather(*(check(g) for g in games))
        await browser.close()
    from collections import Counter
    print('SWITCH_AUDIT',json.dumps(Counter(x['status'] for x in results)),flush=True)
    for x in results:
        if x['status']!='ok': print('SWITCH_RESULT',json.dumps(x,ensure_ascii=False,separators=(',',':')),flush=True)
    (ROOT/'switch-cover-audit-results.json').write_text(json.dumps(results,ensure_ascii=False,indent=2))
asyncio.run(main())
