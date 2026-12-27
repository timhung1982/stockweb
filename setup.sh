#!/bin/bash
cd "$(dirname "$0")" || exit 1
python -m pip install --disable-pip-version-check -q -r requirements.txt || { echo "網頁工具沒有裝好，請重新執行。"; exit 1; }
for i in $(seq 5); do
  [ -f stock.db ] && python check.py && exit 0
  echo "下載股票資料庫（約 2 GB）"
  curl -L --fail -C - --retry 3 -o stock.db.part "https://huggingface.co/datasets/kknono668/stock-db/resolve/main/stock.db" && mv -f stock.db.part stock.db || sleep 5
done
[ -f stock.db ] && python check.py
