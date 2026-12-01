import {classify,summarize,lookup} from './market-engine.mjs';
import assert from 'node:assert/strict';
const game={title_ja:'星のカービィ',platform_id:'gb'};
const item=(title,price=1000,url='https://store.shopping.yahoo.co.jp/test/item.html')=>({title,price,url,used:true});
for(const [title,expected] of [['中古 GB 星のカービィ ソフトのみ','loose'],['中古 ゲームボーイ 星のカービィ 箱付き 説明書あり','boxed'],['GB 星のカービィ 未開封','sealed'],['中古 GB 星のカービィ','unknown'],...['GB 星のカービィ2','GBA 星のカービィ','ゲームボーイカラー 星のカービィ','星のカービィ ソフトのみ','GB 星のカービィ 箱のみ','GB 星のカービィ ジャンク','GB 星のカービィ まとめ売り','GB 星のカービィ DX','GB 星のカービィ ソフトのみ 箱付き 説明書あり'].map(t=>[t,'reject'])])assert.equal(classify(game,item(title)),expected,title);
const a=[800,1000,1500].map((p,i)=>item('GB 星のカービィ ソフトのみ',p,'https://store.shopping.yahoo.co.jp/test/'+i+'.html'));
const s=summarize(game,[...a,a[0],item('GB 星のカービィ2',9000)]);
assert.deepEqual(s.groups.loose,{count:3,min:800,max:1500,median:1000,sufficient:true});
assert.equal(s.groups.boxed,null);
const missing=await lookup(game,{},()=>{throw Error('must not request')});assert.equal(missing.yahoo.status,'not_configured');assert.equal(missing.rakuten.status,'permission_required');
const mock=async u=>{assert.equal(u.hostname,'shopping.yahooapis.jp');assert.equal(u.searchParams.get('condition'),'used');return {ok:true,json:async()=>({hits:a.map(x=>({...x,name:x.title,condition:'used',inStock:true}))})}};
const result=await lookup(game,{YAHOO_SHOPPING_APP_ID:'test-only'},mock);assert.equal(result.yahoo.summary.groups.loose.median,1000);
const failed=await lookup(game,{YAHOO_SHOPPING_APP_ID:'test-only'},async()=>({ok:false,status:403}));assert.equal(failed.yahoo.status,'auth_failed');assert.equal(failed.yahoo.summary,null);

const rakutenMock=async (u,opts)=>{assert.equal(u.hostname,'openapi.rakuten.co.jp');assert.equal(opts.headers.accessKey,'test-only');return {ok:true,json:async()=>({items:a.map((x,i)=>({itemName:'中古 '+x.title,itemPrice:x.price,itemUrl:'https://item.rakuten.co.jp/test/'+i+'/',availability:1}))})}};
const rakutenResult=await lookup(game,{RAKUTEN_APP_ID:'test-only',RAKUTEN_ACCESS_KEY:'test-only',RAKUTEN_PRIVATE_USE_APPROVED:'true'},rakutenMock);
assert.equal(rakutenResult.rakuten.summary.groups.loose.median,1000);

console.log('All assertions passed; synthetic fixtures only.');

for(const [title,expected] of [
 ['中古 GB ゲームボーイ 星のカービィ GAMEBOY 箱取説なし 任天堂 Nintendo','loose'],
 ['中古 ゲームボーイ 星のカービィ 箱・説明書付き 動作確認済み','boxed'],
 ['中古 GB 星のカービィ 箱説なし','loose'],
 ['中古 GB 星のカービィ 箱付','unknown'],
 ['中古 GB 星のカービィ 箱付 説明書なし','unknown'],
 ['中古 GB 星のカービィ2 箱説なし','reject'],
 ['中古 ゲームボーイアドバンス 星のカービィ','reject'],
 ['中古 GB 星のカービィ 箱付き 説明書付き 海外版','reject'],
 ['中古 GB 星のカービィ 説明書のみ','reject'],
 ['中古 GB 星のカービィ まとめ売り','reject']])assert.equal(classify(game,item(title)),expected,title);
assert.equal((await lookup(game,{YAHOO_SHOPPING_APP_ID:'test-only'},async()=>({ok:false,status:429}))).yahoo.status,'rate_limited');
assert.equal((await lookup(game,{RAKUTEN_APP_ID:'test-only',RAKUTEN_ACCESS_KEY:'test-only'},()=>{throw Error('not permitted')})).rakuten.status,'permission_required');
