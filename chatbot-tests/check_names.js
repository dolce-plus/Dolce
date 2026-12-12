// Lists every name in chatbot_answer_table.csv that is NOT written exactly as in the app, and what it was matched to.
const {chromium}=require('playwright'); const fs=require('fs');
(async()=>{
 const st=JSON.parse(fs.readFileSync(require('path').join(__dirname,'fixture.json'),'utf8')).store;
 const b=await chromium.launch(); const p=await b.newPage();
 await p.route(/supabase\.co|cdn|googleapis|gstatic|unpkg|jsdelivr/,r=>r.abort());
 await p.addInitScript(()=>{ window.Capacitor={isNativePlatform:()=>true,getPlatform:()=>'ios',Plugins:{}}; });
 await p.goto('file://'+require('path').join(__dirname,'..','index.html')); await p.waitForTimeout(1000);
 const r=await p.evaluate((st)=>{ Object.keys(st).forEach(k=>{ if(st[k]!=null) STORE[k]=st[k]; }); window.todayIso=()=>'2026-12-12'; return botTableCheck(); },st);
 
 const bad=r.filter(x=>x.exact!=='exact');
 const seen=new Set(); bad.forEach(x=>{ const k=x.name+'|'+x.col; if(seen.has(k)) return; seen.add(k); console.log(`${({closest:"matched to closest",versions:"all versions",missing:"NOT FOUND"})[x.exact].padEnd(18)} ${x.col.padEnd(9)} ${x.name}  →  ${x.app}${x.ended?' (ENDED)':''}`); });
 await b.close(); })();
