#!/bin/bash
# Runs both chatbot test files against index.html and prints "X/195 passed", "X/472 passed" + the failures.
# Needs Node.js and Playwright once: npm install playwright && npx playwright install chromium
# Order after editing chatbot_phrase_list.csv, chatbot_answer_table.csv or chatbot_word_combos.csv:
#   python3 tools/embed_phrases.py
#   bash chatbot-tests/run_tests.sh
cd "$(dirname "$0")"
echo "== chatbot_auto_tests.csv (answers) =="
node run_auto.js chatbot_auto_tests.csv ../index.html auto_out.json && python3 score_auto.py chatbot_auto_tests.csv auto_out.json test_report.csv
echo; echo "== chatbot_wording_tests.csv (answer keys) =="
node run_auto.js chatbot_wording_tests.csv ../index.html wording_out.json && python3 score_wording.py chatbot_wording_tests.csv wording_out.json wording_report.csv
rm -f auto_out.json wording_out.json
echo; echo "Names in the answer table that are not written exactly as in the app:"
node check_names.js
