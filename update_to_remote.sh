#!/bin/bash

# 密码计算器项目 - Git 更新脚本
# 使用方法: bash update_to_remote.sh

echo "========================================="
echo "开始更新密码计算器项目到远程仓库"
echo "========================================="
echo ""

# 1. 检查 Git 是否已初始化
if [ ! -d ".git" ]; then
    echo "❌ 未检测到 Git 仓库，开始初始化..."
    git init
    echo "✅ Git 仓库初始化完成"
else
    echo "✅ Git 仓库已存在"
fi

# 2. 检查远程仓库配置
echo ""
echo "📡 检查远程仓库配置..."
REMOTE_URL=$(git remote get-url origin 2>/dev/null)

if [ -z "$REMOTE_URL" ]; then
    echo "❌ 未配置远程仓库"
    echo "请输入您的 GitHub 仓库地址（例如：https://github.com/username/password-calculator.git）："
    read REPO_URL
    git remote add origin "$REPO_URL"
    echo "✅ 远程仓库已配置：$REPO_URL"
else
    echo "✅ 远程仓库已配置：$REMOTE_URL"
fi

# 3. 移动新文件到正确位置
echo ""
echo "📁 整理项目文件..."

# 创建 .github/workflows 目录
mkdir -p .github/workflows

# 移动 Deploy.yml（如果存在临时文件）
if [ -f ".github-workflows-Deploy.yml" ]; then
    mv .github-workflows-Deploy.yml .github/workflows/Deploy.yml
    echo "✅ Deploy.yml 已移动到正确位置"
fi

# 移动 history-README.md 到 history版本 文件夹
if [ -f "history-README.md" ] && [ -d "history版本" ]; then
    mv history-README.md "history版本/README.md"
    echo "✅ README.md 已移动到 history版本 文件夹"
fi

# 4. 添加所有文件
echo ""
echo "📦 添加文件到 Git..."
git add .
echo "✅ 文件添加完成"

# 5. 查看将要提交的文件
echo ""
echo "📋 即将提交的文件："
git status --short

# 6. 提交更改
echo ""
echo "💾 提交更改..."
COMMIT_MESSAGE="更新密码计算器项目

- 添加 GitHub Actions 自动部署配置
- 添加 .gitignore 文件
- 添加 CHANGELOG.md 更新日志
- 添加 history版本 说明文档
- 优化项目结构"

git commit -m "$COMMIT_MESSAGE"

if [ $? -eq 0 ]; then
    echo "✅ 提交成功"
else
    echo "⚠️  没有需要提交的更改"
fi

# 7. 推送到远程仓库
echo ""
echo "🚀 推送到远程仓库..."
echo "即将推送到远程仓库，请确认："
echo "远程地址: $(git remote get-url origin)"
echo ""
echo "按 Enter 继续，按 Ctrl+C 取消..."
read

# 获取当前分支名
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)

# 推送到远程
git push -u origin "$CURRENT_BRANCH"

if [ $? -eq 0 ]; then
    echo ""
    echo "========================================="
    echo "✅ 成功推送到远程仓库！"
    echo "========================================="
    echo ""
    echo "📝 下一步操作："
    echo "1. 访问您的 GitHub 仓库"
    echo "2. 进入 Settings -> Pages"
    echo "3. Source 选择 'gh-pages' 分支"
    echo "4. 等待几分钟后访问您的网站"
    echo ""
else
    echo ""
    echo "========================================="
    echo "❌ 推送失败"
    echo "========================================="
    echo ""
    echo "可能的原因："
    echo "1. 网络连接问题"
    echo "2. 没有推送权限（需要配置 SSH 密钥或 Personal Access Token）"
    echo "3. 远程仓库地址错误"
    echo ""
    echo "请检查错误信息并重试"
fi
