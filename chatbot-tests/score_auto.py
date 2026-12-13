import csv,json,re,sys,html as H
tests=list(csv.DictReader(open(sys.argv[1],encoding='utf-8')))
res={r['n']:r for r in json.load(open(sys.argv[2]))['res']}
def sq(s): return re.sub(r'[^a-z0-9]','',H.unescape(s).lower().replace('’',"'").replace("'s",'s'))
def lev(a,b):
  prev=list(range(len(b)+1))
  for i,ca in enumerate(a,1):
    cur=[i]
    for j,cb in enumerate(b,1): cur.append(min(prev[j]+1,cur[j-1]+1,prev[j-1]+(ca!=cb)))
    prev=cur
  return prev[-1]
def found(want,names):
  if not re.search(r'[A-Za-z0-9]{2}',want.replace('$t$','')) and '$' in want: return any(want in n for n in names)
  w=sq(want)
  return any(w in sq(n) or (len(w)>=8 and lev(w,sq(n)[:len(w)+2])<=2) for n in names)
def toks(a): return set(re.split(r'[\s/+]+',(a or '').lower()))-{''}
rows=[]; ok=0
for t in tests:
  n=t['#']; r=res.get(n) or {}; b=r.get('bot') or {}
  fails=[]; exp_act=t['Expected action'].split(' ')[0].strip()
  act=b.get('action','(none)')
  if r.get('err'): fails.append('error: '+r['err'][:120])
  if act!=exp_act: fails.append(f'action {act} (expected {exp_act})')
  ec=[c.strip() for c in t['Expected concern(s)'].split(',') if c.strip()]
  gc=b.get('concerns',[]) or []
  if ec and sorted(ec)!=sorted(gc): fails.append(f'concerns {gc} (expected {ec})')
  ea=t['Expected area'].strip()
  if ea:
    have=set().union(*[toks(a) for a in (b.get('areas') or [])]) if b.get('areas') else set()
    have|=toks(b.get('topArea',''))
    if not (toks(ea)&have): fails.append(f"area {b.get('areas')} / top item area '{b.get('topArea','')}' (expected {ea})")
  names=[i['n'] for i in (b.get('items') or [])]+list(b.get('chips') or [])
  for m in [x.strip() for x in t['Must show (at least these)'].split(';') if x.strip()]:
    if m.startswith('(') or m.startswith('current offers'):
      if 'sunscreen' in m and not any('sunscreen' in x.lower() for x in names): fails.append('no sunscreen products shown')
      continue
    if not found(m,names): fails.append('missing: '+m)
  items_only=[i['n'] for i in (b.get('items') or [])]   # question chips are options, not shown treatments
  for m in [x.strip() for x in t['Must NOT show'].split(';') if x.strip()]:
    if found(m,items_only): fails.append('should not show: '+m)
  fr=(t.get('First result must be') or '').strip()
  if fr:
    items=b.get('items') or []
    first=items[0]['n'] if items else '(nothing)'
    if not found(fr,[first]): fails.append(f'first result is {first} (expected {fr})')
  txt=re.sub(r'\s+',' ',H.unescape(re.sub('<[^>]+>',' ',r.get('html',''))))
  if 'Tap any item' in txt: fails.append('old footer')
  said=re.sub(r'\s+',' ',H.unescape(re.sub(r'<button[^>]*>.*?</button>|<a[^>]*>.*?</a>',' ',r.get('html',''),flags=re.S))); said=re.sub('<[^>]+>',' ',said); said=re.sub(r'\s+',' ',said).strip()
  if not (b.get('items') or []) and not said: fails.append('no text in the answer')
  actual=f"{act} | concerns: {', '.join(gc) or '-'} | areas: {', '.join(b.get('areas') or []) or '-'} | " + ' | '.join(f"{i['sec']}: {i['n']}" for i in (b.get('items') or [])[:12]) + (f" | chips: {', '.join(b.get('chips'))}" if b.get('chips') else '') + ('' if (b.get('items') or []) else f" | says: {said[:200]}")
  rows.append({'n':n,'msg':t['Client message'],'expected':f"{t['Expected action']} | {t['Expected concern(s)']} | {ea} | must: {t['Must show (at least these)']} | not: {t['Must NOT show']}"+(f" | first: {fr}" if fr else ''),'actual':actual,'fails':fails})
  if not fails: ok+=1
print(f'{ok}/{len(rows)} passed')
for x in rows:
  if x['fails']: print(f"#{x['n']} {x['msg']} → {'; '.join(x['fails'])}\n      got: {x['actual'][:260]}")
if len(sys.argv)>3:
  with open(sys.argv[3],'w',newline='',encoding='utf-8-sig') as f:
    w=csv.writer(f); w.writerow(['#','Client message','Expected','What the bot gave','Result'])
    for x in rows: w.writerow([x['n'],x['msg'],x['expected'],x['actual'],'PASS' if not x['fails'] else 'FAIL: '+'; '.join(x['fails'])])
