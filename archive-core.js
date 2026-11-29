/* Pure calculation helpers — no DOM, network or account writes. */
const ArchiveCore=(()=>{
'use strict';
const date=v=>{const s=String(v||'').slice(0,10);if(!/^\d{4}-\d{2}-\d{2}$/.test(s))return '';const d=new Date(s+'T00:00:00Z');return Number.isFinite(d.getTime())&&d.toISOString().slice(0,10)===s?s:''};
const count=v=>Math.max(0,Number(v)||0);
const list=(d,k)=>Array.isArray(d[k])?d[k]:[];
function timeline(d,hideHidden=false){
 const out=[], games=new Map(list(d,'user_games').map(g=>[g.id,g]));
 const add=(kind,when,gid,item,label,minutes=0)=>{const day=date(when);if(day&&games.has(gid))out.push({kind,date:day,gid,id:String(item||gid),label:String(label||''),minutes:count(minutes)})};
 for(const g of games.values()){add('start',g.first_played_on,g.id,g.id,'');add('clear',g.cleared_on,g.id,g.id,'');add('master',g.mastered_on,g.id,g.id,'')}
 for(const a of list(d,'achievements'))if(a.completed&&(!hideHidden||!a.is_hidden))add('achievement',a.completed_at,a.user_game_id,a.id,a.title);
 for(const s of list(d,'play_sessions'))add('session',s.played_on,s.user_game_id,s.id,s.note,s.duration_minutes);
 for(const j of list(d,'journal_entries'))add('journal',j.entry_on,j.user_game_id,j.id,j.title);
 for(const x of list(d,'collection_items'))add('collection',x.purchased_on,x.user_game_id,x.id,x.edition_name||x.package_type);
 return out.sort((a,b)=>b.date.localeCompare(a.date)||a.kind.localeCompare(b.kind)||a.id.localeCompare(b.id));
}
function annual(d,year){const events=timeline(d,true).filter(x=>x.date.startsWith(year+'-')),monthly=Array.from({length:12},(_,i)=>({month:i+1,minutes:0,clears:0,achievements:0})),games=new Map(),unique=k=>new Set(events.filter(e=>e.kind===k).map(e=>e.gid)).size;
 for(const e of events){const m=monthly[Number(e.date.slice(5,7))-1];if(e.kind==='session'){m.minutes+=e.minutes;games.set(e.gid,(games.get(e.gid)||0)+e.minutes)}if(e.kind==='clear')m.clears++;if(e.kind==='achievement')m.achievements++}
 return {events,monthly,starts:unique('start'),clears:unique('clear'),masters:unique('master'),achievements:events.filter(e=>e.kind==='achievement').length,purchases:events.filter(e=>e.kind==='collection').length,journals:events.filter(e=>e.kind==='journal').length,minutes:monthly.reduce((n,m)=>n+m.minutes,0),days:new Set(events.map(e=>e.date)).size,top:[...games].sort((a,b)=>b[1]-a[1]).slice(0,5)};
}
const metrics=['clear','master','physical','achievement','experience'];
function validGoal(g){return !!g&&typeof g.id==='string'&&g.id.length<=100&&typeof g.title==='string'&&g.title.trim().length>0&&g.title.length<=100&&metrics.includes(g.metric)&&['all','platform','series'].includes(g.scope)&&typeof g.scopeId==='string'&&(g.scope==='all'||g.scopeId.length>0)&&Number.isInteger(g.target)&&g.target>=1&&g.target<=100000&&(!g.year||/^\d{4}$/.test(g.year))}
function goals(settings){return Array.isArray(settings?.archiveGoalsV1)?settings.archiveGoalsV1.filter(validGoal).slice(0,100):[]}
function mergeGoal(settings,goal,remove=false){if(!validGoal(goal))throw Error('목표 데이터 형식이 올바르지 않습니다.');const source=settings&&typeof settings==='object'&&!Array.isArray(settings)?settings:{},all=Array.isArray(source.archiveGoalsV1)?source.archiveGoalsV1:[];const next=all.filter(g=>g?.id!==goal.id);if(!remove)next.push(goal);if(next.length>100)throw Error('목표는 최대 100개까지 등록할 수 있습니다.');return {...source,archiveGoalsV1:next}}
function goalProgress(d,g){
 if(!validGoal(g))return {value:0,target:0,percent:0,available:false,remaining:0};
 const cs=new Map(list(d,'games').map(c=>[c.id,c])),ids=new Set(list(d,'game_series').filter(r=>r.series_id===g.scopeId).map(r=>r.game_id)),p=list(d,'platforms').find(p=>p.id===g.scopeId);
 const scoped=list(d,'user_games').filter(u=>g.scope==='all'||(g.scope==='platform'?(cs.get(u.catalog_id)?.platform_id===g.scopeId||(!u.catalog_id&&p&&u.original_platform_override===p.name)):ids.has(u.catalog_id))),allowed=new Map(scoped.map(u=>[u.id,u])), unique=new Set();
 const eligible=when=>!g.year||date(when).startsWith(g.year+'-'),key=u=>u.catalog_id?'c:'+u.catalog_id:'u:'+u.id;
 if(g.metric==='achievement'){for(const a of list(d,'achievements'))if(allowed.has(a.user_game_id)&&a.completed&&!a.is_hidden&&eligible(a.completed_at))unique.add(a.id)}
 else if(g.metric==='physical'){for(const x of list(d,'collection_items'))if(allowed.has(x.user_game_id)&&x.ownership_type==='실물'&&eligible(x.purchased_on))unique.add(key(allowed.get(x.user_game_id)))}
 else for(const u of scoped){if(g.metric==='clear'&&['클리어','올클 완료'].includes(u.status)&&eligible(u.cleared_on))unique.add(key(u));if(g.metric==='master'&&u.status==='올클 완료'&&eligible(u.mastered_on))unique.add(key(u));if(g.metric==='experience'&&u.status!=='예정'&&eligible(u.first_played_on))unique.add(key(u))}
 const value=unique.size,available=g.scope==='all'||(g.scope==='platform'?!!p:list(d,'series').some(s=>s.id===g.scopeId));return {value,target:g.target,percent:Math.min(100,Math.floor(value/g.target*100)),remaining:Math.max(0,g.target-value),available};
}
function scopeCoverage(d,scope,id){
 const ids=new Set(scope==='series'?list(d,'game_series').filter(r=>r.series_id===id).map(r=>r.game_id):list(d,'games').filter(c=>c.platform_id===id).map(c=>c.id)),catalogIds=new Set(list(d,'games').map(c=>c.id));for(const x of ids)if(!catalogIds.has(x))ids.delete(x);
 const gs=list(d,'user_games').filter(g=>ids.has(g.catalog_id)),personal=new Map(gs.map(g=>[g.id,g.catalog_id])),distinct=f=>new Set(gs.filter(f).map(g=>g.catalog_id)).size,owned=new Set(list(d,'collection_items').filter(x=>x.ownership_type==='실물'&&personal.has(x.user_game_id)).map(x=>personal.get(x.user_game_id))).size;
 return {total:ids.size,experienced:distinct(g=>g.status!=='예정'),cleared:distinct(g=>['클리어','올클 완료'].includes(g.status)),mastered:distinct(g=>g.status==='올클 완료'),owned};
}
function legacyImageList(j){const a=Array.isArray(j)?j:j?.images??j?.achievements;if(!Array.isArray(a))throw Error('images 또는 achievements 배열이 필요합니다.');return a}
function legacyPlan(j,d){if(!j||!Array.isArray(j.games)||j.games.length>5000)throw Error('Retro Log games 배열이 필요합니다 (최대 5,000개).');
 const seen=new Set(),old=new Map(list(d,'user_games').filter(g=>g.legacy_id!=null).map(g=>[String(g.legacy_id),g])),out=[];let games=0,achievements=0,skippedGames=0,skippedAchievements=0,total=0;
 for(const g of j.games){if(!g||typeof g.title!=='string'||!g.title.trim()||typeof g.id!=='string'||!g.id.trim()||seen.has(g.id))throw Error('잘못되거나 중복된 게임 ID/제목입니다.');seen.add(g.id);if(g.achievements!=null&&!Array.isArray(g.achievements))throw Error('업적 배열이 올바르지 않습니다.');const x=old.get(g.id),existing=new Set(x?list(d,'achievements').filter(a=>a.user_game_id===x.id&&a.legacy_id!=null).map(a=>String(a.legacy_id)):[]),local=new Set(),ach=[];
 if(x)skippedGames++;else games++;for(const a of g.achievements||[]){if(++total>50000)throw Error('업적 50,000개를 초과했습니다.');if(!a||typeof a.id!=='string'||!a.id.trim()||local.has(a.id)||typeof a.title!=='string'||!a.title.trim())throw Error('잘못되거나 중복된 업적 ID/제목입니다.');local.add(a.id);if(existing.has(a.id)){skippedAchievements++;continue}ach.push(a);achievements++}
 if(!x||ach.length)out.push({g,ach,existingId:x?.id||null});
 }return {out,games,achievements,skippedGames,skippedAchievements};
}
function legacyExportGames(gs,achievements){return gs.map(g=>{const raw=g.legacy_data&&typeof g.legacy_data==='object'?g.legacy_data:{};return {id:String(g.legacy_id||g.id),title:g.title,altTitle:g.ja||'',originalPlatform:g.system||'기타',playedPlatform:g.played_platform||'기타',releaseDate:g.date||'',genre:g.genre_override||g.catalog?.genre||'기타',status:g.status||'예정',coverImage:g.cover||'',note:g.note||'',createdAt:raw.createdAt||g.created_at||'',updatedAt:g.updated_at||raw.updatedAt||'',achievements:achievements.filter(a=>a.user_game_id===g.id).slice().sort((a,b)=>(Number(a.sort_order)||0)-(Number(b.sort_order)||0)).map(a=>({id:String(a.legacy_id||a.id),title:a.title,description:a.description||'',difficulty:a.difficulty||'보통',category:a.category||'미분류',image:a.image_url||'',isHidden:Boolean(a.is_hidden),completed:Boolean(a.completed),completedAt:a.completed_at||'',note:a.note||'',order:a.sort_order??0,updatedAt:a.updated_at||''}))}})}
function mergeMissingGoals(current,backup){const src=current&&typeof current==='object'&&!Array.isArray(current)?current:{},all=Array.isArray(src.archiveGoalsV1)?src.archiveGoalsV1:[],seen=new Set(all.map(g=>g?.id)),added=[];for(const g of goals(backup)){if(!seen.has(g.id)&&all.length+added.length<100){added.push(g);seen.add(g.id)}}return {settings:{...src,archiveGoalsV1:[...all,...added]},added}}
function completionDate(old,completed,entered,now=new Date().toISOString()){if(!completed)return null;if(entered){if(entered===date(old?.completed_at))return old.completed_at;return entered}return old?.completed?null:now}
return Object.freeze({date,timeline,annual,validGoal,goals,mergeGoal,goalProgress,scopeCoverage,legacyImageList,legacyPlan,legacyExportGames,mergeMissingGoals,completionDate});
})();