# Llama 使用指南

## 简介
Llama 是 Meta 开发的开源大语言模型系列，支持本地部署和微调。

## 本地运行

### 使用Ollama
```bash
# 下载并运行Llama3
ollama run llama3

# 使用Python调用
import requests
response = requests.post('http://localhost:11434/api/generate', json={
    'model': 'llama3',
    'prompt': '你好！',
    'stream': False
})
print(response.json()['response'])
```

### 使用llama.cpp
```bash
# 编译llama.cpp
git clone https://github.com/ggerganov/llama.cpp
cd llama.cpp && make

# 运行模型
./main -m models/llama-7b.gguf -p "你好" -n 128
```

## 微调

### 使用Transformers
```python
from transformers import AutoModelForCausalLM, AutoTokenizer, TrainingArguments
from peft import LoraConfig, get_peft_model
from trl import SFTTrainer

model = AutoModelForCausalLM.from_pretrained("meta-llama/Llama-3-8b")
tokenizer = AutoTokenizer.from_pretrained("meta-llama/Llama-3-8b")

# LoRA配置
peft_config = LoraConfig(
    r=16,
    lora_alpha=32,
    target_modules=["q_proj", "v_proj"],
    lora_dropout=0.05,
    bias="none",
    task_type="CAUSAL_LM"
)

model = get_peft_model(model, peft_config)
```

## 模型版本
- **Llama 3** - 最新版本，8B/70B参数
- **Llama 2** - 上一代，7B/13B/70B参数
- **Code Llama** - 代码专用版本

## 部署建议
1. 7B模型需要8GB内存
2. 13B模型需要16GB内存
3. 70B模型需要40GB+内存或GPU
4. 使用量化减少内存占用
