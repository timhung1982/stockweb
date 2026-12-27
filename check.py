import sqlite3, sys
try:
    c = sqlite3.connect("file:stock.db?mode=ro", uri=True)
    d = c.execute("SELECT MAX(日期) FROM 日頻").fetchone()[0]
    n = c.execute("SELECT COUNT(*) FROM 日頻 WHERE 日期 = ?", (d,)).fetchone()[0]
    c.execute("SELECT 還原收盤價 FROM 日頻 WHERE 股號 = '2330' ORDER BY 日期 DESC LIMIT 1").fetchone()[0]
    print(f"資料庫正常，最新日期 {d}，共 {n} 檔股票")
except Exception as e:
    print("資料庫還不能用：", e)
    sys.exit(1)
