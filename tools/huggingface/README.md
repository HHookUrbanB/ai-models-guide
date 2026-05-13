# HuggingFace 使用指南

## 简介
HuggingFace 是最大的AI模型社区，提供模型、数据集和Spaces。

## Transformers库

### 安装
```bash
pip install transformers torch
```

### 文本分类
```python
from transformers import pipeline

classifier = pipeline("sentiment-analysis")
result = classifier("我今天心情很好！")
print(result)  # [{'label': 'POSITIVE', 'score': 0.9998}]
```

### 文本生成
```python
from transformers import pipeline

generator = pipeline("text-generation", model="gpt2")
text = generator("人工智能的未来是", max_length=50)
print(text[0]['generated_text'])
```

### 问答系统
```python
from transformers import pipeline

qa = pipeline("question-answering")
result = qa(
    question="Python是什么？",
    context="Python是一种广泛使用的高级编程语言。"
)
print(result['answer'])
```

## 模型Hub

### 搜索模型
```python
from huggingface_hub import list_models

# 搜索中文模型
models = list(list_models(search="chinese", sort="downloads", limit=5))
for model in models:
    print(f"{model.id}: {model.downloads} downloads")
```

### 下载模型
```python
from transformers import AutoModel, AutoTokenizer

model_name = "bert-base-chinese"
tokenizer = AutoTokenizer.from_pretrained(model_name)
model = AutoModel.from_pretrained(model_name)
```

## Datasets库

### 加载数据集
```python
from datasets import load_dataset

dataset = load_dataset("imdb")
print(dataset['train'][0])
```

### 自定义数据集
```python
from datasets import Dataset

data = {"text": ["你好", "世界"], "label": [1, 0]}
dataset = Dataset.from_dict(data)
```

## Spaces

### 创建Space
1. 访问 huggingface.co/spaces
2. 点击 "Create new Space"
3. 选择SDK（Gradio/Streamlit）
4. 上传代码

### Gradio示例
```python
import gradio as gr

def greet(name):
    return f"你好，{name}！"

demo = gr.Interface(fn=greet, inputs="text", outputs="text")
demo.launch()
```

## 最佳实践

1. 使用缓存减少下载时间
2. 选择合适精度（FP16/BF16）
3. 使用Pipeline简化代码
4. 关注模型许可证
