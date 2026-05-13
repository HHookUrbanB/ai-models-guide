@echo off
chcp 65001 >nul
echo === 检查GitHub仓库是否存在 ===

REM 检查仓库是否存在
curl -s -o nul -w "%%{http_code}" https://api.github.com/repos/HHookUrbanB/ai-models-guide > temp.txt
set /p response=<temp.txt
del temp.txt

if "%response%"=="200" (
    echo ✅ 仓库已存在，开始推送...
    
    REM 推送代码
    git push -u origin main
    
    if errorlevel 1 (
        echo ❌ 推送失败，请检查认证信息
    ) else (
        echo ✅ 代码推送成功！
        echo 🔗 项目地址: https://github.com/HHookUrbanB/ai-models-guide
        
        echo.
        echo ⚠️  即将删除本地文件...
        set /p confirm="确认删除本地项目文件？(y/N): "
        
        if /i "!confirm!"=="y" (
            cd ..
            rmdir /s /q ai-models-guide
            echo ✅ 本地文件已删除
        ) else (
            echo ❌ 保留本地文件
        )
    )
) else (
    echo ❌ 仓库尚未创建，请先创建GitHub仓库
    echo 🔗 创建地址: https://github.com/new
    echo 仓库名: ai-models-guide
)
pause
