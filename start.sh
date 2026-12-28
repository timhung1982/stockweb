#!/bin/bash
cd "$(dirname "$0")" || exit 1
網址() {
  if [ -n "$CODESPACE_NAME" ]; then
    echo "https://${CODESPACE_NAME}-8501.${GITHUB_CODESPACES_PORT_FORWARDING_DOMAIN:-app.github.dev}"
  else
    echo "http://localhost:8501"
  fi
}
說明() {
  printf '\n\n==== 準備好了 ====\n網頁沒有自己打開的話，按住 Ctrl，再點下面這個網址：\n\n%s\n\n' "$(網址)"
}
if curl -fs http://localhost:8501/_stcore/health >/dev/null; then 說明; exit 0; fi
[ -f stock.db ] || bash setup.sh
echo "網頁開啟中，這個視窗請不要關掉。"
(for i in $(seq 60); do sleep 1; curl -fs http://localhost:8501/_stcore/health >/dev/null && { sleep 1; 說明; break; }; done) &
python -m streamlit run app.py
