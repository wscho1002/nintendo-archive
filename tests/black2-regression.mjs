import vm from 'node:vm';
import assert from 'node:assert/strict';
import fs from 'node:fs';
const html=fs.readFileSync(new URL('../checklists/black2.html',import.meta.url),'utf8');
const code=html.split('<script>')[1].split('</script>')[0];
let row=null,revision=0,offline=false;
const remote={
 async read(r){if(offline)throw Error('offline');return r&&r===row?.revision?false:structuredClone(row)},
 async save(r,p){if(offline)throw Error('offline');if((row?.revision||null)!==r)return null;row={progress:structuredClone(p),revision:++revision};return revision}
};
const key='na:checklist:black2:v1:uid%3Agame';
function device(seed={},shared){
 const els={},storage=shared||{[key]:JSON.stringify(seed)};
 const ctx=vm.createContext({document:{getElementById:id=>els[id]??={value:'',selectedOptions:[{textContent:'test'}]}},location:{hash:'#uid%3Agame'},localStorage:{getItem:k=>storage[k]??null,setItem:(k,v)=>storage[k]=v},alert:()=>{},confirm:()=>true,setTimeout:()=>{},clearTimeout(){},console,remoteMock:()=>remote});
 vm.runInContext(code+';cloud=remoteMock();const cached=JSON.parse(localStorage.getItem(cacheKey)||"null");if(cached){base=validate(cached.base);rev=cached.rev;initial=cached.initial;if(cached.starting)starting=cached.starting}',ctx);
 return s=>vm.runInContext(s,ctx)
}
const a=device({'tutor0-1':{완료:true},'pk-333':{등록:true,목격:true}}),b=device();
await a('sync()');await b('sync()');
assert(b('state["pk-333"].등록'));assert(b('state["tutor0-1"].완료'));assert.equal(b("all('도구').length"),270);assert.equal(b('data.length'),2318);assert.equal(b("all('메달').length"),255);assert.equal(b('byId.size'),b('raw.length'));
a('state["pk-333"].note="파비코";persist()');b('state["pk-333"].보관=true;persist()');
await Promise.all([a('sync()'),b('sync()')]);await a('sync()');await b('sync()');
for(const d of [a,b])assert(d('state["pk-333"].보관&&state["pk-333"].note==="파비코"'));
b('group="도감";setup();$("scope").value="all";bulk(true)');assert.equal(b('all(group).filter(done).length'),649);assert(!b('state["pk-334"]["직접 포획"]'));b('$("undo").onclick()');assert.equal(b('all(group).filter(done).length'),1);
b('group="메달";setup();$("scope").value="page";bulk(true)');assert.equal(b('all(group).filter(done).length'),50);
b('picked.add("med-1");$("scope").value="picked";bulk(false)');assert.equal(b('all(group).filter(done).length'),49);
await b('sync()');await a('sync()');assert.equal(a('all("메달").filter(done).length'),49);
a('cloud.achievements=async()=>[{title:ach[0].title,completed:true}];');await a('$("match").onclick()');assert(a('state["goal-1"].완료'));
await a('sync()');
// Concurrent tabs, offline writes, page reload, resumed cloud save.
const shared={[key]:JSON.stringify(row.progress),[key+':synced']:JSON.stringify({base:row.progress,rev:row.revision,initial:false})};
const c=device({},shared),d=device({},shared);
offline=true;c('state["pk-334"]={등록:true,목격:true};persist()');d('state["pk-333"].note="동시 수정";persist()');await c('sync()');await d('sync()');
const reopened=device({},shared);assert(reopened('state["pk-334"].등록&&state["pk-333"].note==="동시 수정"'));
offline=false;await reopened('sync()');await b('sync()');assert(b('state["pk-334"].등록&&state["pk-333"].note==="동시 수정"'));
reopened('state["pk-334"].등록=false;persist()');await reopened('sync()');await b('sync()');assert(!b('state["pk-334"].등록'));
const first=device({'pk-333':{등록:false,note:'stale'},'pk-335':{등록:true}});
first('state["pk-333"].note="new local edit";persist()');await first('sync()');
assert(first('state["pk-333"].등록&&state["pk-333"].note==="new local edit"&&state["pk-335"].등록'));
// JSON restore validation, counter consistency, and no unintended tutor rows.
assert(first('validate({"tutor0-1":{"완료":true}})["tutor0-1"].완료'));
assert.throws(()=>first('validate({"pk-333":{"note":"".repeat(1001)+"x".repeat(1001)}})'));
assert(first('state["track-1"]={amount:0,완료:true};!done(byId.get("track-1"))'));
assert(first('state["track-1"]={amount:100};done(byId.get("track-1"))'));
console.log('PASS Black 2 progress, revision collision, shared tabs, offline recovery, bulk/undo and migrated records');
