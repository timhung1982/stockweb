#!/bin/bash
cd "$(dirname "$0")" || exit 1
if curl -fs http://localhost:8501/_stcore/health >/dev/null; then echo "網頁已經開著。"; exit 0; fi
[ -f stock.db ] || bash setup.sh
echo "網頁開啟中，這個視窗請不要關掉。"
python -m streamlit run app.py
