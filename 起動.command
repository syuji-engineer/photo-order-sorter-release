#!/bin/bash
# 写真注文仕分けツール 起動スクリプト（Python標準ライブラリのみ・追加インストール不要）
# ダブルクリックで実行してください。
cd "$(dirname "$0")" || exit 1

if ! command -v python3 >/dev/null 2>&1; then
  echo "python3 が見つかりませんでした。"
  echo "Macには標準でPythonが入っていますが、見つからない場合は一度「システム設定」からアップデートを確認してください。"
  read -p "Enterキーで終了します..." _
  exit 1
fi

PORT=8765
while lsof -i TCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; do
  PORT=$((PORT + 1))
done

URL="http://127.0.0.1:${PORT}/写真注文仕分け.html"
echo "写真注文仕分けツールを起動しています..."
echo "ブラウザが自動で開きます。このウィンドウを閉じるとツールも終了しますので、作業中は閉じないでください。"

( sleep 1; open "$URL" ) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
