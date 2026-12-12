#!/bin/bash
# Runs all chatbot tests against index.html and prints "X/195 passed" + the failures.
# Needs Node.js and Playwright once: npm install playwright && npx playwright install chromium
# Order after editing chatbot_phrase_list.csv:
#   python3 tools/embed_phrases.py index.html chatbot_phrase_list.csv
#   bash chatbot-tests/run_tests.sh
cd "$(dirname "$0")"
node run_auto.js chatbot_auto_tests.csv ../index.html auto_out.json && python3 score_auto.py chatbot_auto_tests.csv auto_out.json test_report.csv
