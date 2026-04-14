#!/bin/bash

# ====================== your config ======================
PROJECT_DIR="/home/evan/code/cjcnewindex"
BUILD_DIR="${PROJECT_DIR}/docs/.vitepress/dist"
SERVER_IP="1.1.1.1"
SERVER_PORT="11111"
SERVER_PASS="passwrod"
REMOTE_DIR="/usr/share/nginx/chwhtml/chwindex"
# ======================================================

echo "====================================="
echo " CJCloud-Production 自动发布脚本"
echo "====================================="

# project dir
cd "${PROJECT_DIR}" || exit 1

# build
echo "→ 打包中：pnpm run docs:build"
pnpm run docs:build

# dist
cd "${BUILD_DIR}" || exit 1

# auto rsyn
echo "→ 同步到服务器..."
sshpass -p "${SERVER_PASS}" \
rsync -avz --delete \
  -e "ssh -p ${SERVER_PORT}" \
  ./ \
  root@${SERVER_IP}:${REMOTE_DIR}

echo "====================================="
echo " ✅ 发布完成！"
echo "====================================="
