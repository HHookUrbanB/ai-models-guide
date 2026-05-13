# Gemini 使用指南

## 简介
Gemini 是 Google 开发的多模态AI模型，支持文本、图像、音频和视频理解。

## API 调用

### Python
```python
import google.generativeai as genai

genai.configure(api_key="your-api-key")
model = genai.GenerativeModel('gemini-pro')

response = model.generate_content("解释机器学习的基本概念")
print(response.text)
```

### 多模态示例
```python
import PIL.Image

model = genai.GenerativeModel('gemini-pro-vision')
image = PIL.Image.open('image.jpg')

response = model.generate_content(["描述这张图片", image])
print(response.text)
```

## 模型系列
- **Gemini Pro** - 文本处理
- **Gemini Pro Vision** - 多模态理解
- **Gemini Ultra** - 最强性能（即将推出）

## 与其他模型对比
| 特性 | Gemini | GPT-4 | Claude |
|------|--------|-------|--------|
| 多模态 | ✅ | ✅ | ✅ |
| 长上下文 | 1M tokens | 128K | 200K |
| 代码能力 | 强 | 强 | 强 |
| 中文支持 | 良好 | 良好 | 良好 |

## 最佳实践
1. 利用多模态能力处理复杂任务
2. 使用长上下文处理大文档
3. 结合Google生态系统使用
