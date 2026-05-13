# Obsidian AI 集成指南

## 简介
Obsidian 是强大的知识管理工具，支持多种AI插件增强功能。

## AI插件推荐

### 1. Obsidian Copilot
- 基于LLM的对话助手
- 支持GPT、Claude、本地模型
- 笔记内对话和总结

### 2. Smart Connections
- 自动笔记关联
- 语义搜索
- 知识图谱增强

### 3. Text Generator
- AI文本生成
- 模板和提示词
- 多模型支持

## 配置示例

### 使用本地Ollama
```json
{
  "model": "llama3",
  "api_base": "http://localhost:11434",
  "temperature": 0.7
}
```

### 使用OpenAI API
```json
{
  "model": "gpt-4",
  "api_key": "your-api-key",
  "temperature": 0.7
}
```

## 工作流示例

### 1. 研究笔记增强
```
1. 创建研究笔记
2. 使用AI总结长文档
3. 自动生成标签和链接
4. 语义搜索相关笔记
```

### 2. 写作助手
```
1. 创建写作大纲
2. AI扩展段落
3. 语法和风格检查
4. 自动生成摘要
```

### 3. 知识管理
```
1. 导入外部文档
2. AI自动分类
3. 生成知识图谱
4. 定期复习提醒
```

## 最佳实践
1. 合理组织笔记结构
2. 使用标签和链接建立关联
3. 定期备份和同步
4. 结合多种插件使用
