# Claude 使用指南

## 简介
Claude 是 Anthropic 开发的 AI 助手，以安全、可靠著称。

## API 调用示例

### Python
```python
import anthropic

client = anthropic.Anthropic(api_key="your-api-key")
message = client.messages.create(
    model="claude-3-5-sonnet-20241022",
    max_tokens=1024,
    messages=[
        {"role": "user", "content": "你好！请介绍一下你自己。"}
    ]
)
print(message.content[0].text)
```

### Node.js
```javascript
const Anthropic = require('@anthropic-ai/sdk');
const client = new Anthropic({ apiKey: 'your-api-key' });

const message = await client.messages.create({
    model: 'claude-3-5-sonnet-20241022',
    max_tokens: 1024,
    messages: [{ role: 'user', content: '你好！' }]
});
console.log(message.content[0].text);
```

## 模型系列
- **Claude 3.5 Sonnet** - 平衡性能与成本
- **Claude 3 Opus** - 最强性能
- **Claude 3 Haiku** - 快速响应

## 最佳实践
1. 明确指令，避免歧义
2. 使用系统提示设定角色
3. 合理设置max_tokens
4. 处理API限流

## 定价
- 输入: $3/百万token (Sonnet)
- 输出: $15/百万token (Sonnet)
