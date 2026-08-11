#!/bin/bash
set -euo pipefail

ROOT="/Users/jay/Documents/XiZhouo.github.io"
export PATH="$ROOT/.tools/node-v22.18.0-darwin-arm64/bin:$ROOT/.tools/gh_2.74.0_macOS_arm64/bin:$PATH"
cd "$ROOT"

echo "==> 检查登录"
gh auth status

echo "==> 配置本仓库 git 用户"
git config user.name "Zhu Junjie"
git config user.email "1652050031@qq.com"

echo "==> 确保在 source 分支并提交最新改动"
git checkout -B source
git add .gitignore README.md _config.yml _config.landscape.yml package.json package-lock.json scaffolds source themes .github deploy.sh
git diff --cached --quiet || git commit -m "Initialize Hexo blog source."

echo "==> 配置远程并推送 source"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/XiZhouo/XiZhouo.github.io.git"
git push -u origin source

echo "==> 生成静态站点"
npm install
npx hexo clean
npx hexo generate

echo "==> 部署 public 到 main（GitHub Pages）"
DEPLOY_DIR="$(mktemp -d)"
cp -R public/. "$DEPLOY_DIR/"
touch "$DEPLOY_DIR/.nojekyll"
cd "$DEPLOY_DIR"
git init
git checkout -B main
git config user.name "Zhu Junjie"
git config user.email "1652050031@qq.com"
git add .
git commit -m "Deploy Hexo site"
git push --force "https://github.com/XiZhouo/XiZhouo.github.io.git" main
cd "$ROOT"
rm -rf "$DEPLOY_DIR"

echo "==> 启用 GitHub Pages"
gh api -X POST repos/XiZhouo/XiZhouo.github.io/pages \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ 2>/dev/null \
|| gh api -X PUT repos/XiZhouo/XiZhouo.github.io/pages \
  -f build_type=legacy \
  -f source[branch]=main \
  -f source[path]=/ 2>/dev/null \
|| echo "Pages 可能已开启，可在仓库 Settings → Pages 确认"

echo
echo "完成！稍等 1-2 分钟后访问：https://XiZhouo.github.io"
