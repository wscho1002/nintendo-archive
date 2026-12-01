// Run only with your own authorized credentials, never sample keys.
// node experiments/live-probe.mjs "星のカービィ" gb
import {lookup} from './market-engine.mjs';
const [title,platform]=process.argv.slice(2);
if(!title||!platform){console.error('Usage: node experiments/live-probe.mjs "Japanese title" platform_id');process.exit(2)}
if(!process.env.YAHOO_SHOPPING_APP_ID&&!(process.env.RAKUTEN_PRIVATE_USE_APPROVED==='true'&&process.env.RAKUTEN_APP_ID&&process.env.RAKUTEN_ACCESS_KEY)){console.error('No authorized API configuration. No request sent.');process.exit(2)}
if(process.env.MARKET_LIVE_TEST_APPROVED!=='true'){console.error('Set MARKET_LIVE_TEST_APPROVED=true only after checking usage permission.');process.exit(2)}
try{
 const result=await lookup({title_ja:title,platform_id:platform},process.env);
 // Diagnostics only. Do not write provider data to files, logs, or Git.
 const statuses=Object.fromEntries(Object.entries(result).map(([name,v])=>[name,{status:v.status,accepted:Object.values(v.summary?.groups||{}).reduce((n,x)=>n+(x?.count||0),0),representativeGroups:Object.values(v.summary?.groups||{}).filter(x=>x?.sufficient).length,rejected:v.summary?.rejected??null}]));
 console.log(JSON.stringify(statuses,null,2));
 if(!Object.values(statuses).some(v=>v.status==='ok'&&v.accepted>0))process.exitCode=1;
}catch{console.error('Live probe failed. No prices saved.');process.exitCode=1}
