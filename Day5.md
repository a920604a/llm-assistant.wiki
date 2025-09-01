昨天，我把 PDF 轉化為**向量寶石**，存入了我的魔法空間（Storage Layer）。今天，我迎來了一位全新的魔法夥伴：Ollama 模型。它是我的智慧問答核心，能將知識寶石轉化為即時答案，就像魔法師手中的水晶球。

第一次呼叫 Ollama，我的心情既期待又緊張，深怕錯過FOMO。我設計了一個簡單的 call_ollama 函數，就像對模型伸出第一支魔杖：

```python
def call_ollama(prompt: str) -> str:
    logger.info(f"呼叫 Ollama 模型 {MODEL_NAME}，prompt: {prompt}")
    response = requests.post(
        f"{OLLAMA_API_URL}/api/generate",
        json={"model": MODEL_NAME, "prompt": prompt, "stream": False},
    )
    response.raise_for_status()
    raw = response.json()["response"]
    cleaned = clean_json_string(raw)
    return cleaned

```
為了讓 Ollama 在本地順利運行，我使用 Docker 建立模型服務與 WebUI(optional)：
```

services:
  ollama:
    image: ollama/ollama
    container_name: ollama
    ports:
      - "11434:11434"
    volumes:
      - ./ollama_models:/root/.ollama
  open-webui:
    image: ghcr.io/open-webui/open-webui:cuda
    container_name: open-webui
    ports:
      - "3011:8080"
    volumes:
      - ./data/open-webui:/app/backend/data
    restart: always
    environment:
      - WEBUI_USERNAME=admin@example.com # ✅ 自訂帳號
      - WEBUI_PASSWORD=123456798# ✅ 自訂密碼
      - OLLAMA_BASE_URL=http://ollama:11434
    extra_hosts:
      - host.docker.internal:host-gateway

```

第一次測試，我使用 LangChain 封裝模型，建立 llm_context，讓 Ollama 能自動生成結構化的 Markdown 答案，並翻譯成指定語言。這就像我從魔法空間中取出寶石，經過魔法加工，變成可以直接閱讀的智慧晶球：

```python
def llm_context(
    context: str,
    query: str,
    user_language: str = "Traditional Chinese",
    temperature: float = 0.5,
    system_prompt: str = "",
    user_id: str = "anonymous",
):
    chat_model = ChatOllama(model=MODEL_NAME, temperature=temperature, base_url=OLLAMA_API_URL)

    prompt = ChatPromptTemplate.from_template(
        """
    {system_prompt}
    You are an expert note organizer and Markdown formatter.
    Please read the following context and question, and provide a well-structured answer
    using headings, subheadings, bullet points, and numbering where appropriate.

    Context:
    {context}

    Question:
    {question}

    Translate the summary to {user_language}. Output ONLY in {user_language}, formatted clearly for readability with headings, bullet points, and numbering.
    """
    )

    chain = prompt | chat_model
    resp = chain.invoke(
        {
            "system_prompt": system_prompt,
            "context": context,
            "question": query,
            "user_language": user_language,
        },
    )

    return resp.content



if __name__ == "__main__":
    context = "LangChain 是一個用於構建 LLM 應用的框架。"
    query = "什麼是 LangChain？"
    result = llm_context(
        context, query, temperature=0.6, system_prompt="請用繁體中文回答。"
    )
    print(result)
```


有了這個封裝，我第一次問 Ollama：「什麼是 LangChain？」
它不僅回答清楚，還能自動翻譯成繁體中文，像魔法師從水晶球中揭示知識寶藏的秘密。

為了讓 Ollama 更精準理解我的意圖，我又設計了 `rewrite_query` 函數，幫助模型把原始問題轉換成最適合檢索的格式。這就像我先對魔法寶石施法，使其能更快速被水晶球辨識：

```python
def rewrite_query(query: str, user_id: str) -> str:
    chat_model = ChatOllama(model=MODEL_NAME, temperature=0.6, base_url=OLLAMA_API_URL)
    prompt_template = """
    You are a professional query rewriting assistant.

    Original Question:
    {question}

    Rewrite the question clearly and concisely for information retrieval.
    Only output the rewritten query, do not answer it.
    """
    prompt = ChatPromptTemplate.from_template(prompt_template)
    chain = prompt | chat_model
    resp = chain.invoke({"question": query})
    return resp.content


```

今天，我不只是第一次呼叫模型，更正式與 Ollama 建立了連結，讓它成為知識探索的同伴。冒險的第五天，我感受到，魔法不只是程式碼，而是真正能幫助我從魔法空間（Storage Layer）中召喚知識寶石、完成任務的力量。