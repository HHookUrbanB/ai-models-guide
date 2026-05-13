# GPT 使用指南

## 简介
GPT (Generative Pre-trained Transformer) 是 OpenAI 开发的系列模型。

## API 调用示例

### Python
```python
from openai import OpenAI

client = OpenAI(api_key="your-api-key")
response = client.chat.completions.create(
    model="gpt-4",
    messages=[
        {"role": "system", "content": "你是一个有帮助的助手。"},
        {"role": "user", "content": "解释量子计算的基本原理。"}
    ]
)
print(response.choices[0].message.content)
```

## 模型对比
| 模型 | 上下文长度 | 特点 | 价格 |
|------|------------|------|------|
| GPT-4o | 128K | 多模态，快速 | 中等 |
| GPT-4 Turbo | 128K | 强大推理 | 较高 |
| GPT-3.5 Turbo | 16K | 经济实惠 | 低 |

## Function Calling
```python
tools = [
    {
        "type": "function",
        "function": {
            "name": "get_weather",
            "description": "获取天气信息",
            "parameters": {
                "type": "object",
                "properties": {
                    "location": {"type": "string", "description": "城市名"}
                }
            }
        }
    }
]
```

## 最佳实践
1. 使用系统消息设定角色
2. 分步骤复杂任务
3. 利用Function Calling扩展能力
4. 监控token使用量
