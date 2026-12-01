// Isolated prototype. Never display fixtures as live prices.
const aliases={fc:['ファミコン','FC'],fds:['ディスクシステム','FDS'],sfc:['スーパーファミコン','SFC'],gb:['ゲームボーイ','GAME BOY','GAMEBOY','GB'],gbc:['ゲームボーイカラー','GAME BOY COLOR','GAMEBOY COLOR','GBC'],gba:['ゲームボーイアドバンス','GAME BOY ADVANCE','GAMEBOY ADVANCE','GBA'],n64:['NINTENDO64','ニンテンドー64','N64'],gc:['ゲームキューブ','GC'],ds:['ニンテンドーDS','NDS','DS'],wii:['Wii'],wiiu:['Wii U'],'3ds':['ニンテンドー3DS','3DS'],switch:['Nintendo Switch','ニンテンドースイッチ','Switch'],switch2:['Nintendo Switch 2','ニンテンドースイッチ2','Switch2'],vb:['バーチャルボーイ','VB']};
const norm=s=>String(s??'').normalize('NFKC').toLowerCase();
const compact=s=>norm(s).replace(/[\s\p{P}\p{S}]/gu,'');
const tokens=Object.entries(aliases).flatMap(([id,a])=>a.map(n=>[id,norm(n)])).sort((a,b)=>b[1].length-a[1].length);
const deny=/ジャンク|動作未確認|動作不良|故障|互換品|海賊版|レプリカ|コピー品|海外版|北米版|欧州版|まとめ売り|セット売り|複数本|攻略本|サウンドトラック|説明書のみ|箱のみ|ケースのみ|空箱|ダウンロードコード|本体のみ|予約/;
export function classify(game,item){
 if(!game?.title_ja||!aliases[game.platform_id]||!Number.isSafeInteger(item?.price)||item.price<=0||item.price>100000000)return 'reject';
 const title=norm(item.title),desc=norm(item.description),all=title+' '+desc,needle=norm(game.title_ja).trim();
 if(deny.test(title)||deny.test(desc)||!needle||!title.includes(needle)||item.used!==true&&!/中古|未開封/.test(title))return 'reject';
 let rest=title.replace(needle,' '),found=new Set();
 for(const [id,n] of tokens){const rx=new RegExp(/^[a-z0-9 ]+$/.test(n)?'(?<![a-z0-9])'+n+'(?![a-z0-9])':n,'gi');if(rx.test(rest)){found.add(id);rest=rest.replace(rx,' ')}}
 if(found.size!==1||!found.has(game.platform_id))return 'reject';
 rest=compact(rest.replace(/箱(?:取説|説明書|説)(?:なし|無し|欠品|付き|付|あり)|箱\s*[・、／/]\s*(?:取扱)?説明書(?:付き|付|あり)|中古品?|新品|未開封|未使用|国内版|日本版|正規品|ソフト(?:のみ|単品)?|カセット(?:のみ)?|カートリッジ(?:のみ)?|ディスク(?:のみ)?|箱(?:付き|付|あり|なし|無し)?|(?:取扱)?説明書(?:付き|付|あり|なし|無し)?|取説(?:付き|付|あり|なし|無し)?|完品|美品|良品|送料無料|送料込み|動作確認済み?(?:です)?|任天堂|ニンテンドー|nintendo|※/g,''));
 if(rest)return 'reject';
 const loose=/ソフトのみ|ソフト単品|カセットのみ|カートリッジのみ|ディスクのみ|箱(?:取説|説明書|説)?(?:なし|無し)/.test(all);
 const boxed=(/箱(?:付き|付|あり)/.test(all)&&/(?:取扱)?説明書(?:付き|付|あり)/.test(all)||/箱\s*[・、／/]\s*(?:取扱)?説明書(?:付き|付|あり)|箱(?:取説|説明書|説)(?:付き|付|あり)/.test(all))&&!/箱(?:取説|説明書|説)?(?:なし|無し|欠品)|説明書(?:なし|無し|欠品)|取説(?:なし|無し|欠品)/.test(all);
 const sealed=/未開封/.test(title)&&!/開封済|開封品|開封確認/.test(desc);
 if(Number(loose)+Number(boxed)+Number(sealed)>1)return 'reject';
 return sealed?'sealed':boxed?'boxed':loose?'loose':'unknown';
}
export function summarize(game,items){
 const bins={loose:[],boxed:[],sealed:[],unknown:[]},seen=new Set();let rejected=0;
 for(const item of items){if(!item?.url||seen.has(item.url))continue;seen.add(item.url);const c=classify(game,item);if(c==='reject')rejected++;else bins[c].push(item.price)}
 return {currency:'JPY',priceType:'asking',groups:Object.fromEntries(Object.entries(bins).map(([k,v])=>{v.sort((a,b)=>a-b);const n=v.length;return [k,n?{count:n,min:v[0],max:v[n-1],median:Math.round((v[(n-1)>>1]+v[n>>1])/2),sufficient:n>=3}:null]})),rejected};
}
const safe=(u,host)=>{try{const x=new URL(u);return x.protocol==='https:'&&x.hostname===host}catch{return false}};
export async function lookup(game,env,fetcher=globalThis.fetch){
 if(!game?.title_ja||!aliases[game.platform_id])throw Error('Invalid game');
 const q=game.title_ja+' '+aliases[game.platform_id][0],output={};
 for(const name of ['yahoo','rakuten']){
  if(name==='rakuten'&&env.RAKUTEN_PRIVATE_USE_APPROVED!=='true'){output[name]={status:'permission_required',summary:null};continue}
  if(name==='yahoo'?!env.YAHOO_SHOPPING_APP_ID:!env.RAKUTEN_APP_ID||!env.RAKUTEN_ACCESS_KEY){output[name]={status:'not_configured',summary:null};continue}
  try{
   const yahoo=name==='yahoo',url=new URL(yahoo?'https://shopping.yahooapis.jp/ShoppingWebService/V3/itemSearch':'https://openapi.rakuten.co.jp/ichibams/api/IchibaItem/Search/20260701');
   const p=yahoo?{appid:env.YAHOO_SHOPPING_APP_ID,query:q,condition:'used',in_stock:'true',results:'20',sort:'-score'}:{applicationId:env.RAKUTEN_APP_ID,keyword:q+' 中古',availability:'1',hits:'20',format:'json',formatVersion:'2',elements:'itemName,itemCaption,itemPrice,itemUrl,availability'};
   for(const [k,v] of Object.entries(p))url.searchParams.set(k,v);
   const res=await fetcher(url,{headers:yahoo?{}:{accessKey:env.RAKUTEN_ACCESS_KEY},signal:AbortSignal.timeout(12000)});
   if(!res.ok){output[name]={status:res.status===429?'rate_limited':res.status===401||res.status===403?'auth_failed':'upstream_error',summary:null};continue}
   const d=await res.json(),items=yahoo?(Array.isArray(d.hits)?d.hits:[]).filter(h=>h.condition==='used'&&h.inStock===true&&safe(h.url,'store.shopping.yahoo.co.jp')).map(h=>({title:h.name,description:h.description,price:h.price,url:h.url,used:true})):(Array.isArray(d.items)?d.items:[]).filter(h=>h.availability===1&&safe(h.itemUrl,'item.rakuten.co.jp')&&/中古/.test(norm(h.itemName))).map(h=>({title:h.itemName,description:h.itemCaption,price:h.itemPrice,url:h.itemUrl,used:true}));
   const summary=summarize(game,items);output[name]={status:'ok',summary,fetchedAt:new Date().toISOString()};
  }catch{output[name]={status:'error',summary:null}}
 }
 return output;
}
