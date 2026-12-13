# tools/embed_phrases.py — copies the two chatbot files into the app:
#   chatbot_phrase_list.csv  (what the message is about)  → between the BOT_CSV markers
#   chatbot_answer_table.csv (what the bot answers)        → between the BOT_ANS markers
#   chatbot_word_combos.csv  (problem word + area word)     → between the BOT_COMBO markers
# Usage: python3 tools/embed_phrases.py [index.html] [chatbot_phrase_list.csv] [chatbot_answer_table.csv] [chatbot_word_combos.csv]
import sys
app=sys.argv[1] if len(sys.argv)>1 else 'index.html'
src=sys.argv[2] if len(sys.argv)>2 else 'chatbot_phrase_list.csv'
ans=sys.argv[3] if len(sys.argv)>3 else 'chatbot_answer_table.csv'
combo=sys.argv[4] if len(sys.argv)>4 else 'chatbot_word_combos.csv'
s=open(app,encoding='utf-8').read()
def put(s,start,end,path):
    t=open(path,encoding='utf-8-sig').read()
    t=t.replace('\\','\\\\').replace('`','\\`').replace('${','\\${')
    a=s.index(start+'`')+len(start)+1; b=s.index('`'+end)
    print('embedded',path,len(t),'chars'); return s[:a]+t+s[b:]
s=put(s,'/*BOT_CSV_START*/','/*BOT_CSV_END*/',src)
s=put(s,'/*BOT_ANS_START*/','/*BOT_ANS_END*/',ans)
s=put(s,'/*BOT_COMBO_START*/','/*BOT_COMBO_END*/',combo)
open(app,'w',encoding='utf-8').write(s)
