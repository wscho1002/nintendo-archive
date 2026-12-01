// Server-side used-item search. Requires approved Yahoo Shopping Client ID.
const cors={"Access-Control-Allow-Origin":"https://wscho1002.github.io","Access-Control-Allow-Headers":"authorization, x-client-info, apikey, content-type","Access-Control-Allow-Methods":"POST, OPTIONS","Content-Type":"application/json","Cache-Control":"no-store"};
const response=(x:unknown,status=200)=>new Response(JSON.stringify(x),{status,headers:cors});
Deno.serve(async req=>{
 if(req.method==="OPTIONS")return new Response(null,{status:204,headers:cors});
 if(req.method!=="POST")return response({error:"method_not_allowed"},405);
 try{
  const token=req.headers.get("Authorization");
  if(!token||!/^Bearer [^\s]+$/.test(token))return response({error:"unauthorized"},401);
  const auth=await fetch(Deno.env.get("SUPABASE_URL")+"/auth/v1/user",{headers:{Authorization:token,apikey:Deno.env.get("SUPABASE_ANON_KEY")||""},signal:AbortSignal.timeout(8000)});
  if(!auth.ok)return response({error:"unauthorized"},401);
  const body=await req.json(),query=typeof body.query==="string"?body.query.trim():"";
  if(!query||query.length>180)return response({error:"invalid_query"},400);
  const appid=Deno.env.get("YAHOO_SHOPPING_APP_ID");
  if(!appid)return response({provider:"yahoo",status:"not_configured",items:[],query});
  const url=new URL("https://shopping.yahooapis.jp/ShoppingWebService/V3/itemSearch");
  for(const [k,v] of Object.entries({appid,query,condition:"used",results:"20",in_stock:"true",sort:"-score"}))url.searchParams.set(k,v);
  const upstream=await fetch(url,{signal:AbortSignal.timeout(12000)});
  if(!upstream.ok)return response({provider:"yahoo",status:"upstream_error",items:[],query});
  const json=await upstream.json();
  const items=(Array.isArray(json.hits)?json.hits:[]).filter((h:any)=>h.condition==="used"&&h.inStock===true&&Number.isFinite(h.price)&&h.price>0&&typeof h.name==="string"&&typeof h.url==="string"&&/^https:\/\/store\.shopping\.yahoo\.co\.jp\//.test(h.url)).slice(0,20).map((h:any)=>({title:h.name.slice(0,300),price:h.price,url:h.url}));
  return response({provider:"yahoo",status:items.length?"ok":"empty",items,query,fetchedAt:new Date().toISOString()});
 }catch{return response({provider:"yahoo",status:"error",items:[]})}
});
