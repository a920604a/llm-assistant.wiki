Day 6｜和 LLM 對話：設計問答的秘密武器


昨天，我完成了 Ollama 模型的整合。今天，我要正式啟動魔法問答流程——RAG（Retrieval-Augmented Generation），這是我智慧問答的核心魔法陣。它能將先前抓到的知識寶石（向量化 PDF）轉化成即時答案，就像法師將水晶球中的碎片拼湊成完整圖像。

我將整個流程拆成五個步驟：

1. Retrieval：從 Qdrant 向量資料庫抓取最相關的知識寶石。
1. Re-ranking：重新排序，挑出最閃亮的碎片。
1. Build context：將選出的知識碎片組裝成問答上下文。
1. LLM generation：呼叫 Ollama 模型，生成完整答案。
1. 輸出結果：將答案回傳給使用者。

整個流程像是一張魔法地圖，我用 Mermaid 畫出來：
```mermaid
flowchart LR
    Query["使用者問題 Query"] --> Retrieval["檢索相關知識碎片"]
    Retrieval --> ReRanking["重新排序碎片"]
    ReRanking --> BuildContext["組裝上下文"]
    BuildContext --> LLM["呼叫 Ollama 生成答案"]
    LLM --> Answer["輸出答案給使用者"]

```
在程式中， RAG：
```python
from api.schemas.SystemSetting import SystemSettings
from arxiv_ingestion.tasks.llm import llm
from arxiv_ingestion.tasks.prompt import build_prompt
from arxiv_ingestion.tasks.rerank import re_ranking
from arxiv_ingestion.tasks.retrieval import retrieval
from prefect import flow, get_run_logger

def rag(query: str, system_settings: SystemSettings, user_id: str = "anonymous") -> str:
    logger = get_run_logger()
    logger.info("Step 1: Retrieval")
    retrieved_chunks, msg = retrieval.submit(query, top_k=system_settings.top_k).result()

    if retrieved_chunks:
        logger.info("Step 2: Re-ranking")
        logger.info(msg)
        reranked = re_ranking.submit(retrieved_chunks, query).result()

        logger.info("Step 3: Build context")
        context = build_prompt.submit(query, reranked).result()
    else:
        logger.warning("No chunks retrieved, fallback to query as prompt")
        context = ""

    prompt = query
    logger.info(f"Step 4: LLM generation with context = {context}")
    answer = llm.submit(
        context,
        prompt,
        user_language=system_settings.user_language,
        user_id=user_id,
        system_prompt=system_settings.system_prompt,
    ).result()

    logger.info(f"Answer generated: {answer[:200]}...")
    return answer

if __name__ == "__main__":
    query = "What is RAG?"
    answer = rag(query, system_settings=SystemSettings(user_language="Traditional Chinese"))
    print(answer)

```

這一天，我學到 RAG 的魔法不只是單純呼叫 LLM，而是先去尋找最有價值的碎片，再將它們組裝成完整上下文，最後交給 Ollama 生成答案。這讓我感覺自己像一名魔法師，在浩瀚知識的世界裡，掌握了將零散寶石拼湊成水晶球的力量。