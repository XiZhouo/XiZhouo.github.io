# XiZhouo's Blog

基于 [Hexo](https://hexo.io/) 的个人博客，部署到 GitHub Pages。

站点地址：https://XiZhouo.github.io

## 本地常用命令

```bash
# 若用本仓库自带的便携 Node：
export PATH="$PWD/.tools/node-v22.18.0-darwin-arm64/bin:$PATH"

npm install
npx hexo server          # 本地预览 http://localhost:4000
npx hexo new "文章标题"   # 新建文章
npx hexo generate        # 生成静态文件
npx hexo deploy          # 部署到 GitHub Pages
```

## 部署说明

`hexo deploy` 会把 `public/` 推送到本仓库的 `main` 分支。  
源码建议放在 `source` 分支备份（首次设置时配置）。
