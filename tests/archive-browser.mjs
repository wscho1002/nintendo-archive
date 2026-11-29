// Local browser regression: no production account, credentials, or network API.
import { createServer } from 'node:http';
import { readFile } from 'node:fs/promises';
import assert from 'node:assert/strict';
import { chromium } from 'playwright';
const root=new URL('../',import.meta.url);
const allowed={'/':'index.html','/index.html':'index.html','/app.js':'app.js','/archive-core.js':'archive-core.js','/style.css':'style.css','/icon.svg':'icon.svg','/manifest.webmanifest':'manifest.webmanifest'};
const types={html:'text/html; charset=utf-8',js:'text/javascript; charset=utf-8',css:'text/css; charset=utf-8',svg:'image/svg+xml',webmanifest:'application/manifest+json'};
const server=createServer(async(req,res)=>{try{const file=allowed[new URL(req.url,'http://localhost').pathname];if(!file){res.writeHead(404);res.end();return}res.writeHead(200,{'Content-Type':types[file.split('.').pop()]});res.end(await readFile(new URL(file,root)))}catch(e){res.writeHead(500);res.end(String(e))}});
await new Promise(r=>server.listen(0,'127.0.0.1',r));
const origin='http://127.0.0.1:'+server.address().port;
const mock=String.raw`
const uid='10000000-0000-4000-8000-000000000001', gid='20000000-0000-4000-8000-000000000001', cid='30000000-0000-4000-8000-000000000001';
const fixture={platforms:[{id:'n64',name:'Nintendo 64',sort_order:1,launch_year:1996}],games:[{id:cid,platform_id:'n64',title_ko:'테스트 젤다',title_ja:'ゼルダ',release_jp:'1998-11-21',nintendo_published:true,cover_url:'data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+X39sAAAAASUVORK5CYII='}],user_games:[{id:gid,user_id:uid,catalog_id:cid,status:'클리어',first_played_on:'2026-11-01',cleared_on:'2026-11-02',next_task:'',manual_minutes:0,tags:[]}],achievements:[{id:'40000000-0000-4000-8000-000000000001',user_id:uid,user_game_id:gid,title:'테스트 업적',category:'던전',difficulty:'보통',completed:false,is_hidden:false,sort_order:0,image_url:null,image_path:null}],play_sessions:[{id:'50000000-0000-4000-8000-000000000001',user_id:uid,user_game_id:gid,played_on:'2026-11-02',duration_minutes:60}],journal_entries:[],reviews:[],collection_items:[],series:[],game_series:[],game_relations:[],game_editions:[],user_preferences:[]};
const ok=(data,count=null)=>({data,error:null,count});let stamp=0;
function query(t){let filters=[],op='read',values=null,wantCount=false;const matches=x=>filters.every(([k,v])=>x[k]===v);function result(){const rows=fixture[t]||(fixture[t]=[]);if(op==='insert'){const xs=(Array.isArray(values)?values:[values]).map(x=>({...x,updated_at:'2026-11-29T00:00:'+String(++stamp).padStart(2,'0')+'Z'}));rows.push(...xs);return ok(xs)}if(op==='update'){const xs=rows.filter(matches);for(const x of xs)Object.assign(x,values,{updated_at:'2026-11-29T00:00:'+String(++stamp).padStart(2,'0')+'Z'});return ok(xs)}const xs=rows.filter(matches);return ok(xs,wantCount?xs.length:null)}
const q={select:(cols,opts)=>{wantCount=Boolean(opts?.count);return q},order:()=>q,eq:(k,v)=>{filters.push([k,v]);return q},is:(k,v)=>{filters.push([k,v]);return q},insert:v=>{op='insert';values=v;return q},update:v=>{op='update';values=v;return q},range:async(a,b)=>{const r=result();return ok(structuredClone(r.data.slice(a,b+1)),r.count)},single:async()=>ok(structuredClone(result().data[0])),then:(resolve,reject)=>Promise.resolve(structuredClone(result())).then(resolve,reject)};return q}
window.supabase={createClient:()=>({from:query,auth:{getSession:async()=>ok({session:{user:{id:uid,email:'fixture@example.test'}}}),onAuthStateChange:()=>({data:{subscription:{unsubscribe(){}}}}),signOut:async()=>ok(null)},storage:{from:()=>({createSignedUrl:async()=>ok({signedUrl:''})})}})};
`;
let browser;
try{
 browser=await chromium.launch({headless:true});
 const page=await browser.newPage({viewport:{width:1280,height:900}});
 page.setDefaultTimeout(15000);
 const errors=[];page.on('pageerror',e=>errors.push(e.message));
 await page.route('https://cdn.jsdelivr.net/**',route=>route.fulfill({contentType:'application/javascript',body:mock}));
 await page.route('https://jdwsoxgrcdbyqyfpjyww.supabase.co/**',route=>route.abort());
 await page.goto(origin);
 await page.locator('#content h1').filter({hasText:'나만의 게임 박물관'}).waitFor();
 assert.equal(await page.locator('.hero-art-tile').count(),1);
 await page.locator('#nav [data-id="chronicle"]').click();
 await page.getByRole('heading',{name:'나의 게임 연대기'}).waitFor();
 await page.locator('[data-chron-year]').selectOption('2026');
 await page.locator('[data-chron-kind]').selectOption('clear');
 assert.equal(await page.locator('.chron-event').count(),1);
 await page.locator('#nav [data-id="goals"]').click();
 await page.getByRole('button',{name:'새 목표 만들기'}).click();
 await page.locator('#modal input[name="title"]').fill('테스트 연간 목표');
 await page.locator('#modal input[name="target"]').fill('2');
 await page.locator('#modal input[name="year"]').fill('2026');
 await page.locator('#modal button[type="submit"]').click();
 await page.locator('.goal-card h3').filter({hasText:'테스트 연간 목표'}).waitFor();
 assert.match(await page.locator('.goal-card .goal-number').innerText(),/1\s*\/\s*2/);
 await page.locator('#nav [data-id="achievements"]').click();
 await page.locator('#global-ach-search').fill('테스트 업적');
 await page.locator('.global-ach-card').filter({hasText:'테스트 업적'}).waitFor();
 await page.locator('#content [data-action="jump-ach"]').first().click();
 await page.locator('#content [data-action="tab"][data-id="images"]').first().click();
 await page.getByRole('heading',{name:'도전과제 이미지 관리'}).waitFor();
 await page.route('https://example.test/**',route=>route.abort());
 const input=page.locator('[data-manager-url]').first();
 await input.fill('https://example.test/achievement.png');
 await page.getByRole('button',{name:'변경 미리보기'}).click();
 await page.getByRole('heading',{name:'이미지 변경 미리보기'}).waitFor();
 assert.equal(await page.locator('#modal .manager-preview-pair').count(),1);
 await page.locator('#close-modal').click();
 page.once('dialog',d=>d.accept());
 await page.getByRole('button',{name:'입력값 저장'}).click();
 await page.locator('#manager-count').filter({hasText:'0개 수정 대기'}).waitFor();
 assert.equal(await page.locator('[data-manager-url]').first().inputValue(),'https://example.test/achievement.png');
 await page.locator('#nav [data-id="home"]').click();
 await page.setViewportSize({width:390,height:844});
 await page.locator('#mobile-nav [data-id="settings"]').click();
 await page.locator('#content [data-id="goals"]').click();
 await page.getByRole('heading',{name:'나의 게임 목표'}).waitFor();
 assert.equal(await page.locator('.goal-card h3').count(),1);
 assert.equal(await page.locator('#mobile-nav [data-id="settings"]').getAttribute('aria-current'),'page');
 await page.locator('#mobile-nav [data-id="settings"]').click();
 await page.getByRole('heading',{name:'기록 상태 점검'}).waitFor();
 assert.equal(await page.getByRole('button',{name:'진단 요약 내보내기'}).count(),1);
 assert.equal(await page.locator('#mobile-sync').isVisible(),false);
 await page.setViewportSize({width:1280,height:900});
 for(const name of ['catalog','library','collection','journal','history','museum','explore','queue','series','stats']){
   await page.locator('#nav [data-id="'+name+'"]').click();
   assert.ok((await page.locator('#content').innerText()).trim().length>0,'Empty route '+name);
 }
 assert.deepEqual(errors,[],'Browser runtime errors');
 console.log('Browser smoke passed: desktop home, chronology, goal save, achievement search, image preview and save, mobile navigation.');
}finally{await browser?.close();await new Promise(r=>server.close(r))}
