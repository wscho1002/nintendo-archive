/* Static offline notice only. Never cache user records, requests or API responses. */
'use strict';
const CACHE='nintendo-archive-offline-2.1.2';
const PREFIX='nintendo-archive-offline-';
const offlineURL=new URL('offline.html',self.registration.scope).href;
function eligibleNavigation(request,scope){
 if(request.method!=='GET'||request.mode!=='navigate')return false;
 const u=new URL(request.url),base=new URL(scope);
 if(u.origin!==base.origin||!u.pathname.startsWith(base.pathname))return false;
 const relative=u.pathname.slice(base.pathname.length);
 return relative===''||relative==='index.html'||relative==='guest.html';
}
self.addEventListener('install',e=>e.waitUntil((async()=>{const c=await caches.open(CACHE);await c.add(new Request(offlineURL,{cache:'reload',credentials:'omit'}));await self.skipWaiting()})()));
self.addEventListener('activate',e=>e.waitUntil((async()=>{for(const key of await caches.keys())if(key.startsWith(PREFIX)&&key!==CACHE)await caches.delete(key);await self.clients.claim()})()));
self.addEventListener('fetch',e=>{if(!eligibleNavigation(e.request,self.registration.scope))return;e.respondWith((async()=>{try{return await fetch(e.request)}catch{const c=await caches.open(CACHE);return await c.match(offlineURL)||new Response('인터넷 연결 후 다시 실행하세요.',{status:503,headers:{'Content-Type':'text/plain; charset=utf-8'}})}})())});
