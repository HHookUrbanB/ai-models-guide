# 快速开始指南

## 5分钟上手AI模型

### 第一步：选择你的路径

#### 路径A：使用云API（最简单）
1. 注册OpenAI/Anthropic/Google账号
2. 获取API密钥
3. 安装Python和相应SDK
4. 运行第一个示例

#### 路径B：本地运行（免费）
1. 安装Ollama
2. 下载模型（如llama3）
3. 开始对话

### 第二步：环境准备

#### Python环境
```bash
# 创建虚拟环境
python -m venv ai-env
source ai-env/bin/activate  # Linux/Mac
# ai-env\Scriptsctivate   # Windows

# 安装必要包
pip install openai anthropic google-generativeai transformers
```

#### API密钥配置
```bash
# Linux/Mac
export OPENAI_API_KEY="your-key"
export ANTHROPIC_API_KEY="your-key"

# Windows
set OPENAI_API_KEY=your-key
set ANTHROPIC_API_KEY=your-key
```

### 第三步：运行第一个示例

#### OpenAI GPT
```python
from openai import OpenAI
client = OpenAI()
response = client.chat.completions.create(
    model="gpt-3.5-turbo",
    messages=[{"role": "user", "content": "你好！"}]
)
print(response.choices[0].message.content)
```

#### 本地Ollama
```python
import requests
response = requests.post('http://localhost:11434/api/generate', json={
    'model': 'llama3',
    'prompt': '你好！',
    'stream': False
})
print(response.json()['response'])
```

## 常见问题

### Q: API调用失败怎么办？
A: 检查网络连接、API密钥是否正确、账户余额是否充足。

### Q: 本地模型运行慢怎么办？
A: 尝试更小的模型、使用GPU加速、增加内存。

### Q: 如何选择模型？
A: 根据需求选择：速度快选小模型，质量高选大模型，隐私要求高选本地模型。

## 下一步学习

1. **Prompt Engineering** - 学习如何编写有效的提示词
2. **API进阶** - 了解流式响应、函数调用等高级功能
3. **本地部署** - 学习模型量化、微调等技术
4. **应用开发** - 使用LangChain等框架构建完整应用
