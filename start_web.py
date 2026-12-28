# 按 VS Code 右上角的 ▶ 時，由這個檔案打開選股網頁
import os
import subprocess
import sys
import urllib.request
import webbrowser

網址 = "http://localhost:8501"
try:
    urllib.request.urlopen(網址 + "/_stcore/health", timeout=2).close()
    已開 = True
except OSError:
    已開 = False

if 已開:
    if os.environ.get("CODESPACES"):
        print("\n網頁已經開著，不用再按 ▶。看右邊那一格就好。")
        print("看不到的話，按住 Ctrl，再點下面這個網址：\n")
        print(f"https://{os.environ['CODESPACE_NAME']}-8501.{os.environ.get('GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN', 'app.github.dev')}\n")
    else:
        print("\n網頁已經開著，幫你打開瀏覽器。\n")
        webbrowser.open(網址)
else:
    print("\n網頁開啟中，這個視窗請不要關掉。要停止時按 Ctrl + C。\n", flush=True)
    try:
        subprocess.call([sys.executable, "-m", "streamlit", "run", sys.argv[-1], "--server.port", "8501"])
    except KeyboardInterrupt:
        pass
