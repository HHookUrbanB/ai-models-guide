# Ollama 本地部署指南

## 简介
Ollama 让你能在本地轻松运行大语言模型，无需云服务。

## 安装

### macOS/Linux
```bash
curl -fsSL https://ollama.com/install.sh | sh
```

### Windows
下载安装程序: https://ollama.com/download

## 基本使用

### 下载并运行模型
```bash
# 运行Llama3
ollama run llama3

# 运行Mistral
ollama run mistral

# 运行CodeLlama（代码专用）
ollama run codellama
```

### 常用命令
```bash
# 列出本地模型
ollama list

# 查看模型信息
ollama show llama3

# 删除模型
ollama rm llama3

# 拉取模型
ollama pull llama3
```

## API调用

### REST API
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "llama3",
  "prompt": "为什么天空是蓝色的？"
}'
```

### Python
```python
import requests

response = requests.post('http://localhost:11434/api/generate', json={
    'model': 'llama3',
    'prompt': '为什么天空是蓝色的？',
    'stream': False
})
print(response.json()['response'])
```

## 模型推荐

| 模型 | 大小 | 用途 | 内存需求 |
|------|------|------|----------|
| llama3 | 4.7GB | 通用对话 | 8GB |
| mistral | 4.1GB | 快速推理 | 8GB |
| codellama | 3.8GB | 代码生成 | 8GB |
| phi3 | 2.3GB | 轻量级 | 4GB |
| gemma | 3.3GB | Google模型 | 8GB |

## 性能优化

### GPU加速
```bash
# 确保CUDA可用
nvidia-smi

# Ollama会自动使用GPU
ollama run llama3
```

### 内存管理
```bash
# 设置内存限制
OLLAMA_MAX_LOADED_MODELS=2 ollama serve
```

## 常见问题

1. **模型下载慢**: 使用代理或镜像源
2. **内存不足**: 选择更小的模型
3. **响应速度慢**: 确保GPU驱动正确安装
