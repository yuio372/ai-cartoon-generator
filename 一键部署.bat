@echo off
chcp 65001 >nul
echo.
echo ========================================
echo   🚀 AI卡通生成器 - 一键部署到互联网
echo ========================================
echo.

REM 检查Git是否安装
git --version >nul 2>&1
if errorlevel 1 (
    echo ❌ 错误：未检测到Git
    echo.
    echo 请先安装Git：https://git-scm.com/download/win
    echo.
    pause
    exit /b 1
)

echo ✅ Git已安装
echo.

REM 检查是否已初始化Git
if not exist .git (
    echo 📦 初始化Git仓库...
    git init
    echo ✅ Git仓库初始化完成
    echo.
) else (
    echo ✅ Git仓库已存在
    echo.
)

REM 检查Git用户配置
git config user.name >nul 2>&1
if errorlevel 1 (
    echo 📝 请配置Git用户信息
    echo.
    set /p username="输入你的GitHub用户名: "
    set /p email="输入你的GitHub邮箱: "
    git config user.name "%username%"
    git config user.email "%email%"
    echo ✅ Git配置完成
    echo.
)

REM 添加文件
echo 📁 添加所有文件到Git...
git add .
echo ✅ 文件添加完成
echo.

REM 提交
echo 💾 提交更改到Git...
set /p commit_msg="输入提交信息（直接回车使用默认）: "
if "%commit_msg%"=="" set commit_msg=AI卡通生成器发布
git commit -m "%commit_msg%"
echo ✅ 提交完成
echo.

REM 检查远程仓库
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    echo.
    echo ⚠️  还未关联GitHub仓库
    echo.
    echo 📝 请按以下步骤操作：
    echo.
    echo 1. 打开浏览器访问: https://github.com/new
    echo 2. 仓库名称填写: ai-cartoon-generator
    echo 3. 选择 Public（公开）
    echo 4. 不要勾选任何初始化选项
    echo 5. 点击 Create repository
    echo.
    set /p repo_url="创建完成后，粘贴仓库地址（例如 https://github.com/用户名/仓库名.git）: "
    
    if not "%repo_url%"=="" (
        git remote add origin %repo_url%
        git branch -M main
        echo.
        echo 📤 正在推送到GitHub...
        git push -u origin main
        
        if errorlevel 1 (
            echo.
            echo ❌ 推送失败，可能需要验证
            echo 💡 提示：如果需要密码，请使用GitHub Personal Access Token
            echo 如何获取Token: https://github.com/settings/tokens
            echo.
        ) else (
            echo ✅ 推送成功！
            echo.
        )
    )
) else (
    echo 📤 推送到GitHub...
    git push
    
    if errorlevel 1 (
        echo ⚠️  推送可能需要验证
        echo.
        git push -u origin main
    )
    echo ✅ 推送成功！
    echo.
)

echo.
echo ========================================
echo   🎉 第一步完成！代码已上传到GitHub
echo ========================================
echo.
echo 📝 下一步：在Render.com部署
echo.
echo 1. 打开浏览器访问: https://render.com
echo 2. 点击 "Sign up with GitHub" 用GitHub登录
echo 3. 点击 "New +" → "Web Service"
echo 4. 找到你的仓库 "ai-cartoon-generator"
echo 5. 点击 "Connect"
echo.
echo 6. 填写配置:
echo    - Name: ai-cartoon-generator
echo    - Region: Singapore
echo    - Build Command: pip install -r requirements.txt
echo    - Start Command: gunicorn app:app --bind 0.0.0.0:$PORT --timeout 120
echo.
echo 7. 选择 "Free" 计划
echo 8. 点击 "Create Web Service"
echo 9. 等待5-10分钟，部署完成！
echo.
echo 📖 详细教程请查看: 发布到互联网教程.md
echo.
echo 🌐 部署完成后，Render会给你一个网址，任何人都可以访问！
echo.
pause
