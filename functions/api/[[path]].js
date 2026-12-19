const json=(data,status=200)=>new Response(JSON.stringify(data),{status,headers:{"content-type":"application/json; charset=utf-8","cache-control":"no-store"}});
export async function onRequest(context){
  const {request}=context;const url=new URL(request.url);
  if(url.pathname==="/api/health"&&request.method==="GET")return json({ok:true,service:"PetSphere API",status:"foundation-only",databaseConfigured:Boolean(context.env?.DB)});
  return json({ok:false,error:"API_NOT_CONFIGURED",message:"PetSphere backend endpoints are not enabled yet. The current release is a static directory preview."},503);
}