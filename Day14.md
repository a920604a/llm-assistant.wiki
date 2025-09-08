
我將整個流程拆成五個步驟：

1. Retrieval：從 Qdrant 向量資料庫抓取最相關的知識寶石。
1. Re-ranking：重新排序，挑出最閃亮的碎片。
1. Build context：將選出的知識碎片組裝成問答上下文。
1. LLM generation：呼叫 Ollama 模型，生成完整答案。
1. 輸出結果：將答案回傳給使用者。

整個流程像是一張魔法地圖，我用 Mermaid 畫出來：
```mermaid
flowchart LR
    Query["使用者問題 Query"] --> Retrieval["Step 1: 檢索相關知識碎片"]
    Retrieval --> ReRanking["Step 2: 重新排序碎片"]
    ReRanking --> BuildContext["Step 3: 組裝上下文 (context)"]
    Query --> BuildContext["Step 3: 組裝上下文 (query)"]
    BuildContext --> LLM["Step 4: 呼叫 LLM 生成答案"]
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
