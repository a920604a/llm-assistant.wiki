Day 6｜和 LLM 對話：設計問答的秘密武器 RAG

----

昨天，我完成了 Ollama 模型的整合。今天，我要正式啟動魔法問答流程——RAG（Retrieval-Augmented Generation），這是我智慧問答的核心魔法陣。它能將先前抓到的知識寶石（向量化 PDF）轉化成即時答案，就像法師將水晶球中的碎片拼湊成完整圖像。


其實 RAG（Retrieval-Augmented Generation） 的概念很簡單：
1. 使用者輸入查詢（Query）
2. 系統先從 資料庫或向量資料庫（local DB / vector store）抓出相關上下文（Context）
3. 將 Query + Context 一起送給 LLM 生成答案
4. 最後可以將結果或使用者交互紀錄儲存，用於後續分析或 fine-tune
```python
search_results = search(query)                   # A -> 從 DB 取得資料
prompt = build_prompt(query, search_results)    # B -> 組成 LLM prompt
answer = llm(prompt)                            # C -> 送到 LLM 生成答案

```
```mermaid
flowchart LR
    DB[(Database)]
    Query[User Query: query]
    SearchResults[search_results]
    Prompt[prompt]
    LLM[LLM Generation]
    Response[response]

    Query -->|search| DB
    DB --> SearchResults
    SearchResults -->|build_prompt| Prompt
    Query -->|build_prompt| Prompt
    Prompt -->|query| LLM
    LLM --> Response

```



這一天，我學到 RAG 的魔法不只是單純呼叫 LLM，而是先去尋找最有價值的碎片，再將它們組裝成完整上下文，最後交給 Ollama 生成答案。這讓我感覺自己像一名魔法師，在浩瀚知識的世界裡，掌握了將零散寶石拼湊成水晶球的力量。