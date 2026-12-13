# Scores chatbot_wording_tests.csv: the answer key the bot used must be the "Expected answer key".
import csv,json,sys
tests=list(csv.DictReader(open(sys.argv[1],encoding='utf-8-sig')))
res={r['n']:r for r in json.load(open(sys.argv[2]))['res']}
ok=0; rows=[]
for t in tests:
  r=res.get(t['#']) or {}; b=r.get('bot') or {}
  keys=b.get('keys') or []
  exp=t['Expected answer key'].strip()
  good=keys==[exp]
  if good: ok+=1
  rows.append([t['#'],t['Client message'],exp,', '.join(keys) or '('+str(b.get('action'))+')','PASS' if good else 'FAIL'])
print(f'{ok}/{len(tests)} passed')
for x in rows:
  if x[4]=='FAIL': print(f"#{x[0]} {x[1]} → got {x[3]} (expected {x[2]})")
if len(sys.argv)>3:
  with open(sys.argv[3],'w',newline='',encoding='utf-8-sig') as f:
    w=csv.writer(f); w.writerow(['#','Client message','Expected answer key','Bot used','Result']); w.writerows(rows)
