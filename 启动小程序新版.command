#!/bin/bash
ROOT="$(cd "$(dirname "$0")" && pwd)"
PORT=8888

# 启动桌面项目里的 demo 服务
if ! lsof -i :"$PORT" -sTCP:LISTEN >/dev/null 2>&1; then
  cd "$ROOT/demo" || exit 1
  python3 serve.py "$PORT" 127.0.0.1 &
  sleep 1
fi

open -a wechatwebdevtools "$ROOT" 2>/dev/null || true

echo "✓ Demo 服务: http://127.0.0.1:$PORT/"
echo "✓ 已在微信开发者工具打开: $ROOT"
echo "  编译后先看到启动页，点「进入最新完整版」即可。"
