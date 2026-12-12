// Runs every test message through the real chatbot code in the app file (no phone needed).
// Usage: node run_auto.js tests.csv app.html out.json [YYYY-MM-DD]
const {chromium}=require('playwright'); const fs=require('fs');
(async()=>{
 const [csvPath,app,out,today]=[process.argv[2],process.argv[3]||require('path').join(__dirname,'..','index.html'),process.argv[4]||'auto_out.json',process.argv[5]||'2026-12-12'];
 const st=JSON.parse(fs.readFileSync(require('path').join(__dirname,'fixture.json'),'utf8')).store;
 const lines=fs.readFileSync(csvPath,'utf8').split(/\r?\n/).filter(Boolean);
 const parse=l=>{ const r=[];let c='',q=false; for(let i=0;i<l.length;i++){const ch=l[i]; if(q){ if(ch=='"'){ if(l[i+1]=='"'){c+='"';i++;} else q=false;} else c+=ch;} else if(ch=='"') q=true; else if(ch==','){r.push(c);c='';} else c+=ch;} r.push(c); return r; };
 const tests=lines.slice(1).map(parse).map(r=>({n:r[0],msg:r[1]}));
 const b=await chromium.launch(); const p=await b.newPage();
 await p.route(/supabase\.co|cdn|googleapis|gstatic|unpkg|jsdelivr/,r=>r.abort());
 const errs=[]; p.on('pageerror',e=>errs.push(e.message));
 await p.addInitScript(()=>{ window.Capacitor={isNativePlatform:()=>true,getPlatform:()=>'ios',Plugins:{}}; });
 await p.goto('file://'+require('path').resolve(app)); await p.waitForTimeout(1200);
 const res=await p.evaluate(({st,tests,today})=>{
   Object.keys(st).forEach(k=>{ if(st[k]!=null) STORE[k]=st[k]; });
   window.todayIso=()=>today; lang='en';
   document.getElementById('aiOverlay').classList.add('open');
   const chat=document.getElementById('aiChat');
   return tests.map(t=>{
     chat.innerHTML=''; chat.dataset.greeted='1'; aiCtx.tagAsk=null; aiCtx.shown=[]; aiCtx.mode=''; aiHold=null;
     let err='';
     try{ aiReply(t.msg); }catch(e){ err=String(e&&e.stack||e); }
     const html=[...chat.children].map(e=>e.innerHTML).join('\n<hr>\n');
     return {n:t.n,msg:t.msg,bot:botLast,html,err};
   });
 },{st,tests,today});
 fs.writeFileSync(out,JSON.stringify({res,errs},null,1));
 console.log('ran',res.length,'page errors',errs.length, res.filter(r=>r.err).length,'reply errors');
 await b.close(); })();
