# Mistral 使用指南

## 简介
Mistral AI 开发的高效开源模型，以性能和效率著称。

## API 调用

### Python
```python
from mistralai.client import MistralClient
from mistralai.models.chat_completion import ChatMessage

client = MistralClient(api_key="your-api-key")
messages = [ChatMessage(role="user", content="你好！")]

response = client.chat(model="mistral-large-latest", messages=messages)
print(response.choices[0].message.content)
```

## 本地部署

### 使用Ollama
```bash
ollama run mistral
```

### 使用vLLM
```bash
pip install vllm
python -m vllm.entrypoints.openai.api_server --model mistralai/Mistral-7B-v0.1
```

## 模型系列
- **Mistral 7B** - 基础模型
- **Mistral Large** - 最强性能
- **Mistral Medium** - 平衡选择
- **Mixtral 8x7B** - 混合专家模型

## 性能对比
| 模型 | 参数 | 性能 | 速度 |
|------|------|------|------|
| Mistral 7B | 7B | 良好 | 快 |
| Mixtral 8x7B | 46B | 优秀 | 中等 |
| Mistral Large | 顶级 | 最佳 | 较慢 |

## 最佳实践
1. 选择合适的模型大小
2. 使用适当的提示格式
3. 利用函数调用能力
4. 监控使用成本
