#!/bin/bash

# AI模型与应用指南 - GitHub推送脚本

echo "=== AI模型与应用指南 - GitHub推送脚本 ==="
echo ""

# 检查git状态
if [ ! -d ".git" ]; then
    echo "错误：当前目录不是git仓库"
    exit 1
fi

# 检查是否有未提交的更改
if [ -n "$(git status --porcelain)" ]; then
    echo "发现未提交的更改，正在提交..."
    git add .
    git commit -m "更新项目内容"
fi

echo "请按照以下步骤操作："
echo ""
echo "1. 在GitHub上创建新仓库："
echo "   - 访问 https://github.com/new"
echo "   - 仓库名：ai-models-guide"
echo "   - 描述：AI模型与应用指南 - 涵盖Claude、GPT、Gemini等主流AI模型及HuggingFace、Ollama、Obsidian等工具"
echo "   - 选择公开或私有"
echo "   - 不要初始化README、.gitignore或License"
echo "   - 点击创建仓库"
echo ""
echo "2. 创建完成后，复制仓库URL"
echo ""
echo "3. 运行以下命令（替换YOUR_USERNAME为你的GitHub用户名）："
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/ai-models-guide.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "或者，如果你想使用SSH："
echo ""
echo "   git remote add origin git@github.com:YOUR_USERNAME/ai-models-guide.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "4. 推送完成后，你的项目将在以下地址可用："
echo "   https://github.com/YOUR_USERNAME/ai-models-guide"
echo ""
echo "=== 完成 ==="
