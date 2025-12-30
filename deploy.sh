#!/bin/bash

# AI卡通生成器快速部署脚本

echo "🚀 AI卡通头像生成器 - 部署助手"
echo "=================================="
echo ""

# 检查Git是否安装
if ! command -v git &> /dev/null; then
    echo "❌ 错误：未安装Git，请先安装Git"
    exit 1
fi

# 初始化Git仓库
if [ ! -d .git ]; then
    echo "📦 初始化Git仓库..."
    git init
    echo "✅ Git仓库初始化完成"
else
    echo "✅ Git仓库已存在"
fi

# 检查是否有.gitignore
if [ ! -f .gitignore ]; then
    echo "⚠️  警告：.gitignore文件不存在"
fi

# 检查是否配置了Git用户信息
if [ -z "$(git config user.name)" ]; then
    echo "📝 配置Git用户信息"
    read -p "输入你的GitHub用户名: " username
    read -p "输入你的邮箱: " email
    git config user.name "$username"
    git config user.email "$email"
    echo "✅ Git配置完成"
fi

# 添加所有文件
echo "📁 添加文件到Git..."
git add .

# 提交
echo "💾 提交更改..."
read -p "输入提交信息 (默认: Initial commit): " commit_msg
commit_msg=${commit_msg:-"Initial commit: AI Cartoon Generator"}
git commit -m "$commit_msg"

# 检查远程仓库
if git remote | grep -q origin; then
    echo "✅ 远程仓库已配置"
    echo "📤 推送到GitHub..."
    git push origin main || git push origin master
else
    echo ""
    echo "⚠️  未配置远程仓库"
    echo "请执行以下命令关联GitHub仓库："
    echo ""
    echo "  git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO.git"
    echo "  git push -u origin main"
    echo ""
fi

echo ""
echo "🎉 部署准备完成！"
echo ""
echo "下一步："
echo "1. 前往 render.com 或 railway.app 创建新项目"
echo "2. 连接你的GitHub仓库"
echo "3. 等待自动部署完成"
echo ""
echo "详细步骤请查看 DEPLOYMENT.md"
