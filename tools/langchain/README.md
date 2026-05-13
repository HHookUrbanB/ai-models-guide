# LangChain 使用指南

## 简介
LangChain 是强大的AI应用开发框架，支持构建复杂的AI工作流。

## 基础概念

### 核心组件
1. **Models** - 语言模型封装
2. **Prompts** - 提示词管理
3. **Chains** - 任务链
4. **Agents** - 智能代理
5. **Memory** - 对话记忆

## 快速开始

### 安装
```bash
pip install langchain langchain-openai langchain-community
```

### 基础示例
```python
from langchain_openai import ChatOpenAI
from langchain_core.prompts import ChatPromptTemplate
from langchain_core.output_parsers import StrOutputParser

# 创建模型
llm = ChatOpenAI(model="gpt-4")

# 创建提示词模板
prompt = ChatPromptTemplate.from_messages([
    ("system", "你是一个有帮助的助手。"),
    ("user", "{input}")
])

# 创建链
chain = prompt | llm | StrOutputParser()

# 运行
result = chain.invoke({"input": "什么是机器学习？"})
print(result)
```

## RAG (检索增强生成)

### 基础RAG
```python
from langchain_community.document_loaders import TextLoader
from langchain_community.vectorstores import FAISS
from langchain_openai import OpenAIEmbeddings
from langchain.text_splitter import CharacterTextSplitter

# 加载文档
loader = loader = TextLoader("document.txt")
documents = loader.load()

# 分割文本
text_splitter = CharacterTextSplitter(chunk_size=1000, chunk_overlap=0)
docs = text_splitter.split_documents(documents)

# 创建向量存储
embeddings = OpenAIEmbeddings()
vectorstore = FAISS.from_documents(docs, embeddings)

# 创建检索器
retriever = vectorstore.as_retriever()
```

## Agent示例

### 工具调用Agent
```python
from langchain.agents import AgentExecutor, create_tool_calling_agent
from langchain_community.tools import DuckDuckGoSearchRun
from langchain_core.prompts import ChatPromptTemplate

# 定义工具
search = DuckDuckGoSearchRun()
tools = [search]

# 创建提示词
prompt = ChatPromptTemplate.from_messages([
    ("system", "你是一个有帮助的助手，可以使用搜索工具。"),
    ("placeholder", "{chat_history}"),
    ("user", "{input}"),
    ("placeholder", "{agent_scratchpad}")
])

# 创建Agent
agent = create_tool_calling_agent(llm, tools, prompt)
agent_executor = AgentExecutor(agent=agent, tools=tools, verbose=True)

# 运行
result = agent_executor.invoke({"input": "今天的新闻是什么？"})
```

## 最佳实践
1. 使用LCEL构建可组合的链
2. 实现适当的错误处理
3. 监控token使用和成本
4. 使用缓存提高性能
