@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo =========================================
echo 开始更新密码计算器项目到远程仓库
echo =========================================
echo.

REM 1. 检查 Git 是否已初始化
if not exist ".git" (
    echo ❌ 未检测到 Git 仓库，开始初始化...
    git init
    echo ✅ Git 仓库初始化完成
) else (
    echo ✅ Git 仓库已存在
)

REM 2. 检查远程仓库配置
echo.
echo 📡 检查远程仓库配置...
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo ❌ 未配置远程仓库
    set /p REPO_URL="请输入您的 GitHub 仓库地址（例如：https://github.com/username/password-calculator.git）："
    git remote add origin !REPO_URL!
    echo ✅ 远程仓库已配置：!REPO_URL!
) else (
    for /f "delims=" %%i in ('git remote get-url origin') do set REMOTE_URL=%%i
    echo ✅ 远程仓库已配置：!REMOTE_URL!
)

REM 3. 移动新文件到正确位置
echo.
echo 📁 整理项目文件...

REM 创建 .github\workflows 目录
if not exist ".github\workflows" mkdir ".github\workflows"

REM 移动 Deploy.yml
if exist ".github-workflows-Deploy.yml" (
    move /y ".github-workflows-Deploy.yml" ".github\workflows\Deploy.yml" >nul
    echo ✅ Deploy.yml 已移动到正确位置
)

REM 移动 history-README.md
if exist "history-README.md" (
    if exist "history版本" (
        move /y "history-README.md" "history版本\README.md" >nul
        echo ✅ README.md 已移动到 history版本 文件夹
    )
)

REM 4. 添加所有文件
echo.
echo 📦 添加文件到 Git...
git add .
echo ✅ 文件添加完成

REM 5. 查看将要提交的文件
echo.
echo 📋 即将提交的文件：
git status --short

REM 6. 提交更改
echo.
echo 💾 提交更改...
git commit -m "更新密码计算器项目 - 添加 GitHub Actions 自动部署配置 - 添加 .gitignore 文件 - 添加 CHANGELOG.md 更新日志 - 添加 history版本 说明文档 - 优化项目结构"

if errorlevel 1 (
    echo ⚠️  没有需要提交的更改
) else (
    echo ✅ 提交成功
)

REM 7. 推送到远程仓库
echo.
echo 🚀 推送到远程仓库...
for /f "delims=" %%i in ('git remote get-url origin') do set REMOTE_URL=%%i
echo 即将推送到远程仓库：!REMOTE_URL!
echo.
pause

REM 获取当前分支名
for /f "delims=" %%i in ('git rev-parse --abbrev-ref HEAD') do set CURRENT_BRANCH=%%i

REM 推送到远程
git push -u origin !CURRENT_BRANCH!

if errorlevel 1 (
    echo.
    echo =========================================
    echo ❌ 推送失败
    echo =========================================
    echo.
    echo 可能的原因：
    echo 1. 网络连接问题
    echo 2. 没有推送权限（需要配置 SSH 密钥或 Personal Access Token）
    echo 3. 远程仓库地址错误
    echo.
    echo 请检查错误信息并重试
) else (
    echo.
    echo =========================================
    echo ✅ 成功推送到远程仓库！
    echo =========================================
    echo.
    echo 📝 下一步操作：
    echo 1. 访问您的 GitHub 仓库
    echo 2. 进入 Settings -^> Pages
    echo 3. Source 选择 'gh-pages' 分支
    echo 4. 等待几分钟后访问您的网站
    echo.
)

pause
