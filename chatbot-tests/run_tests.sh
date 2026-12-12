#!/bin/bash
# Runs all chatbot tests (chatbot_auto_tests.csv) against index.html and prints "X/195 passed" + the failures.
# Needs Node.js and Playwright once: npm install playwright && npx playwright install chromium
# Order after editing chatbot_phrase_list.csv or chatbot_answer_table.csv:
#   python3 tools/embed_phrases.py
#   bash chatbot-tests/run_tests.sh
cd "$(dirname "$0")"
node run_auto.js chatbot_auto_tests.csv ../index.html auto_out.json && python3 score_auto.py chatbot_auto_tests.csv auto_out.json test_report.csv
echo; echo "Names in the answer table that are not written exactly as in the app:"
node check_names.js
