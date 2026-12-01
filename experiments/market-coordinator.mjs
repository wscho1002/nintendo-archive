// Optional transient cache only; never persist upstream prices by default.
// Instantiate per authorized account. This is a single-process limit, not distributed.
export function createMarketCoordinator({lookup,now=Date.now,sleep=ms=>new Promise(r=>setTimeout(r,ms)),cachePermitted=false,ttlMs=300000,minInterval=1200,maxEntries=100,maxQueued=8}={}){
 if(typeof lookup!=='function')throw Error('lookup required');
 const cache=new Map(),pending=new Map();let tail=Promise.resolve(),last=-Infinity;
 const ttl=cachePermitted?Math.max(0,Math.min(300000,ttlMs)):0;
 const key=g=>JSON.stringify([g.platform_id,String(g.title_ja||'').normalize('NFKC')]);
 function get(game){
  if(!game?.platform_id||!game.title_ja)return Promise.reject(Error('Invalid game'));
  const k=key(game),old=cache.get(k);
  if(old&&old.until>now())return Promise.resolve({source:'cache',data:structuredClone(old.data)});
  cache.delete(k);if(pending.has(k))return pending.get(k);
  if(pending.size>=maxQueued)return Promise.resolve({source:'none',status:'busy'});
  const job=tail.then(async()=>{
   const wait=Math.max(0,minInterval-(now()-last));if(wait)await sleep(wait);
   last=now();const result=await lookup(game);
   // Never cache errors, partial failures, missing keys, fixtures, or an empty price set.
   const states=Object.values(result||{});
   const valid=states.some(x=>x.status==='ok'&&Object.values(x.summary?.groups||{}).some(v=>v?.sufficient))&&states.every(x=>['ok','not_configured','permission_required'].includes(x.status));
   if(ttl&&valid){cache.set(k,{until:now()+ttl,data:structuredClone(result)});while(cache.size>maxEntries)cache.delete(cache.keys().next().value)}
   return {source:'live',data:result};
  });tail=job.catch(()=>{});pending.set(k,job);
  job.then(()=>pending.delete(k),()=>pending.delete(k));return job;
 }
 return {get,clear:()=>cache.clear()};
}
