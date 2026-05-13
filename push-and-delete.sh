#!/bin/bash

# AI模型与应用指南 - 推送并删除本地文件

echo "=== 检查GitHub仓库是否存在 ==="

# 检查仓库是否存在
response=$(curl -s -o /dev/null -w "%{http_code}" https://api.github.com/repos/HHookUrbanB/ai-models-guide)

if [ "$response" -eq 200 ]; then
    echo "✅ 仓库已存在，开始推送..."
    
    # 推送代码
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo "✅ 代码推送成功！"
        echo "🔗 项目地址: https://github.com/HHookUrbanB/ai-models-guide"
        
        echo ""
        echo "⚠️  即将删除本地文件..."
        read -p "确认删除本地项目文件？(y/N): " confirm
        
        if [ "$confirm" = "y" ] || [ "$confirm" = "Y" ]; then
            cd ..
            rm -rf ai-models-guide
            echo "✅ 本地文件已删除"
        else
            echo "❌ 保留本地文件"
        fi
    else
        echo "❌ 推送失败，请检查认证信息"
    fi
else
    echo "❌ 仓库尚未创建，请先创建GitHub仓库"
    echo "🔗 创建地址: https://github.com/new"
    echo "仓库名: ai-models-guide"
fi
