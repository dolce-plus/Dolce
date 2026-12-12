# tools/embed_phrases.py — copies chatbot_phrase_list.csv into the app (between the BOT_CSV markers).
import sys,re
app=sys.argv[1] if len(sys.argv)>1 else 'index.html'; src=sys.argv[2] if len(sys.argv)>2 else 'chatbot_phrase_list.csv'
s=open(app,encoding='utf-8').read(); t=open(src,encoding='utf-8').read()
t=t.replace('\\','\\\\').replace('`','\\`').replace('${','\\${')
a=s.index('/*BOT_CSV_START*/`')+len('/*BOT_CSV_START*/`'); b=s.index('`/*BOT_CSV_END*/')
s=s[:a]+t+s[b:]
open(app,'w',encoding='utf-8').write(s); print('embedded',len(t),'chars into',app)
