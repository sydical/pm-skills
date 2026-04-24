#!/bin/bash
# Icemark 原型预览服务器
# 用法: ./preview-prototype.sh <项目名>
# 示例: ./preview-prototype.sh dashboard-html-web

PROJECT_NAME="${1:-demo}"
PROTOTYPE_DIR="$HOME/.openclaw/workspace-pmer/prototypes/$PROJECT_NAME"

if [ ! -d "$PROTOTYPE_DIR" ]; then
    echo "错误：项目目录不存在: $PROTOTYPE_DIR"
    exit 1
fi

echo "🚀 启动原型预览服务器..."
echo "📁 项目: $PROJECT_NAME"
echo "🌐 访问地址: http://localhost:8080"
echo "按 Ctrl+C 停止服务器"
echo ""

cd "$PROTOTYPE_DIR" && python3 -m http.server 8080
