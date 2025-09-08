## 第一部分，是探索與起步：熟悉地形、收集工具、勾勒藍圖（Day 1~10）

- [Day 1｜為什麼我要做 Arxiv Knowledge Assistant？ — 啟程前的思考](https://github.com/a920604a/llm-assistant/wiki/Day1_Why_Arxiv_KA)
- [Day 2｜畫出我的夢想系統：架構圖初探 — 系統藍圖](https://github.com/a920604a/llm-assistant/wiki/Day2_Dream_System_Overview)
  - Storage layer
  - API Layer
  - 第一次勾勒出系統模組與資料流的輪廓
- [Day 3｜攻略第一個據點 — Paper 抓取與知識航線](https://github.com/a920604a/llm-assistant/wiki/Day3)
   - show overview code not detail
   - arxiv pipeline 前身
- [Day 4｜雕琢寶石，建構知識地圖 — PDF 分片與向量索引](https://github.com/a920604a/llm-assistant/wiki/Day4)
   - rag pipeline 前身
- [Day 5｜與 Ollama 模型初次見面 — 本地模型整合](https://github.com/a920604a/llm-assistant/wiki/Day5)
   - rag pipeline 前身
- [Day 6｜和 LLM 對話：設計問答的秘密武器 — RAG 流程](https://github.com/a920604a/llm-assistant/wiki/Day6)
  - show overview code
  - 初步介紹RAG
- [Day 7｜打造前端大廳：React Dashboard 上線 — 使用者互動](https://github.com/a920604a/llm-assistant/wiki/Day7)
- [Day 8｜容器魔法：Docker Compose 讓所有服務共舞 — 容器化](https://github.com/a920604a/llm-assistant/wiki/Day8)
  - docker-compose.storage + dev
- [Day 9｜系統初步整合測試：前後端 api](https://github.com/a920604a/llm-assistant/wiki/Day9)
   - 後端FastAPI apis/ schemas/
   - 介紹 localhost:8000/docs 
- [Day 10｜資料的家：MinIO , Qdrant,  PostgreSQL 的故事 — 文件與資料庫](https://github.com/a920604a/llm-assistant/wiki/Day10)
  - 初步介紹這三個工具，以及為甚麼選他們
  - 不涉及程式碼
  - 探索工具
  - postgresql schema 設計
  - Qdrant schema 設計

## 第二部分：整合與冒險（Day 11~20）
- [Day11｜前後端的愛情故事：API 與 Dashboard 的互動](https://github.com/a920604a/llm-assistant/wiki/Day11)
   - React 前端 with token
   - Firebase 申請
   - backend oauth + limiter
   - 探索工具
   - 介紹apiGateway service 
- [Day12｜界接資料層](https://github.com/a920604a/llm-assistant/wiki/Day12)
  - MinIO, PostgreSQL, Qdrant 程式碼
  - MinIO: create, read, upload
  - PostgreSQL: create, read, upload
  - Qdrant : index, search
  - 介面 `http://localhost:9001/login` `http://localhost:6333/dashboard` 
- [Day13｜組裝成 arxiv ingestion pipeline](https://github.com/a920604a/llm-assistant/wiki/Day13)
  - [Arxiv ingestion pipeline](https://github.com/a920604a/llm-assistant/blob/main/docs/arxiv_ingestion.md)
  - 組合流程
  - 介紹arxiv service 
  - 參考 https://jamwithai.substack.com/p/bringing-your-rag-system-to-life
- [Day14｜RAG 的全流程：從檢索到答案的魔法](https://github.com/a920604a/llm-assistant/wiki/Day14)
  - [完整的 RAG pipeline](https://github.com/a920604a/llm-assistant/blob/main/docs/rag_chat.md)
  - 組合流程
  - 介紹 noteserver service 
- [Day15｜任務小精靈：Celery Worker 如何幫我跑任務 — 任務排程](https://github.com/a920604a/llm-assistant/wiki/Day15)
  - [完整的 Email Subscription pipeline](https://github.com/a920604a/llm-assistant/blob/main/docs/subscription.md)
  - https://github.com/a920604a/llm-assistant/blob/main/docs/Task_queue.md
  - 組合流程
- [Day16｜每日知識快遞：訂閱服務上線](https://github.com/a920604a/llm-assistant/wiki/Day16)
  - 使用 Celery 解偶
  - Google App 密碼頁面 
  - 離峰時間 每日觸發
  - Beat scheduler
  - 介紹 email service 
- [Day17｜守護任務精靈：Prefect 與 Celery 的觀察日記](https://github.com/a920604a/llm-assistant/wiki/Day17)
  - Flower
  - Introduction : Celery =  Broker + Worker + Beat
- [Day18｜測試大冒險：容器整合測試紀錄](https://github.com/a920604a/llm-assistant/wiki/Day18)
- [Day19｜尋找蛛絲馬跡：日誌與除錯筆記](https://github.com/a920604a/llm-assistant/wiki/Day19)
- [Day20｜數字的魔法：Dashboard 資料視覺化](https://github.com/a920604a/llm-assistant/wiki/Day20)
- [Day21｜意外狀況：錯誤處理與異常情境測試](https://github.com/a920604a/llm-assistant/wiki/Day21)
- [Day22｜自動化： Makefile](https://github.com/a920604a/llm-assistant/wiki/Day22)
  - 介紹makefile

## 第三部分：監控與精進（Day 23~30）
- [Day23｜事件追蹤日記：Langfuse 觀察記錄](https://github.com/a920604a/llm-assistant/wiki/Day23)
  - trace LLM api 
- [Day24｜心臟跳動：Prometheus 收集系統生命跡象](https://github.com/a920604a/llm-assistant/wiki/Day24)
  - trace api call
  - Prometheus config
- [Day25｜Redis 監控：Celery 任務精靈在做什麼](https://github.com/a920604a/llm-assistant/wiki/Day25)
- [Day26｜主機與容器的呼吸：Node Exporter 與 cAdvisor](https://github.com/a920604a/llm-assistant/wiki/Day26)
- [Day27｜外部世界的眼睛：Blackbox Exporter 健康檢查](https://github.com/a920604a/llm-assistant/wiki/Day27)
- [Day28｜畫出生命線：Grafana Dashboard 設計](https://github.com/a920604a/llm-assistant/wiki/Day28)
  - 視覺化前面 Observation 的資料
  - https://github.com/a920604a/llm-assistant/blob/main/docs/Observability_Monitoring.md
- [Day29｜rule + alertmanger](https://github.com/a920604a/llm-assistant/wiki/Day29)
- [Day30｜旅程回顧：專案心得與下一步](https://github.com/a920604a/llm-assistant/wiki/Day30)
  - 附上github repo
  - 說明可以實現 一些功能 , health, nginx, 


# 備案

## **序章**

* **Day 0｜啟航宣言**

  * 技術：專案目標、架構總覽、工具選型。
  * 比喻：展開一場知識群島的航海旅程，繪製冒險藍圖。

---

## **第一章：知識群島的發現（基礎建設）**

* **Day 1｜知識藍圖與第一座小島**

  * 技術：arXiv 抓取流程、Celery Beat 定時任務。
  * 比喻：找到第一座小島，把卷軸存入倉庫。

* **Day 2｜魔法空間的建立**

  * 技術：MinIO 作為物件存儲，存放 PDF 與摘要。
  * 比喻：建立魔法倉庫，安全保存古老卷軸。

* **Day 3｜知識寶石的切割**

  * 技術：Chunking 策略、文本切分。
  * 比喻：將巨石切成碎片，才能打磨成寶石。

* **Day 4｜向量座標的召喚**

  * 技術：Embedding → 存入 Qdrant。
  * 比喻：為寶石注入座標光芒，嵌入知識地圖。

* **Day 5｜魔法通道的開啟**

  * 技術：FastAPI + API Gateway。
  * 比喻：建立第一道傳送門，讓冒險者能進出據點。

---

## **第二章：水晶球與召喚術（RAG 問答）**

* **Day 6｜水晶球的覺醒**

  * 技術：整合 Ollama LLM API。
  * 比喻：召喚第一顆能回答問題的水晶球。

* **Day 7｜RAG 儀式的初試**

  * 技術：檢索 → 重組 → LLM 回答。
  * 比喻：用寶石光芒照亮水晶球，回答古老問題。

* **Day 8｜語言的雙生咒語**

  * 技術：中英文翻譯、雙語問答。
  * 比喻：翻譯魔法，讓冒險者能用不同語言交流。

* **Day 9｜提示詞的鍛造**

  * 技術：Prompt Engineering。
  * 比喻：鍛造魔法卷軸，增強水晶球回答的力量。

* **Day 10｜反思法陣的建構**

  * 技術：Agent 反思 / Query Rewriting。
  * 比喻：在水晶球周圍築起反思法陣，提升答案品質。

---

## **第三章：冒險者的聚集（介面與使用者）**

* **Day 11｜冒險者的營地**

  * 技術：React + Vite 前端初始化。
  * 比喻：在海岸邊搭建第一個冒險者營地。

* **Day 12｜Dashboard 的水晶碑**

  * 技術：前端 Dashboard 顯示歷史紀錄。
  * 比喻：立起水晶碑，記錄探險者的對話痕跡。

* **Day 13｜登入的守門人**

  * 技術：Firebase Auth（Google 登入）。
  * 比喻：守門人檢查身份，才能進入營地。

* **Day 14｜營地的火堆**

  * 技術：使用者設定、客製化 Prompt。
  * 比喻：火堆旁，冒險者分享自己的咒語。

* **Day 15｜召喚信鴿**

  * 技術：Email Service → 推送每日論文。
  * 比喻：放飛信鴿，把情報送回冒險者的手裡。

---

## **第四章：知識大陸的治理（監控與測試）**

* **Day 16｜天空之眼**

  * 技術：Grafana + Prometheus 監控。
  * 比喻：天空之眼，監看各地據點的動態。

* **Day 17｜警報的號角**

  * 技術：Alertmanager 設定。
  * 比喻：危機時，號角響徹營地，提醒冒險者。

* **Day 18｜冒險者的試煉**

  * 技術：pytest 單元測試 / 整合測試。
  * 比喻：試煉場，檢驗每個法術與通道是否可靠。

* **Day 19｜自動化的鍛造坊**

  * 技術：Makefile 與 CI/CD Pipeline。
  * 比喻：自動鍛造坊，日夜運轉，產出新的裝備。

* **Day 20｜IaC 的神聖符文**

  * 技術：Docker Compose → Terraform。
  * 比喻：刻寫神聖符文，一鍵召喚整片基建。

---

## **第五章：知識帝國的繁榮（進階功能）**

* **Day 21｜混合檢索的魔導陣**

  * 技術：Hybrid Search (BM25 + Vector)。
  * 比喻：兩種魔力融合，召喚更精準的知識寶石。

* **Day 22｜文件重排的煉金術**

  * 技術：Re-ranking 策略。
  * 比喻：煉金師重新排列寶石，找出最耀眼的光芒。

* **Day 23｜冒險者的評分碑**

  * 技術：Retrieval Evaluation。
  * 比喻：立碑評估，檢驗知識召喚的正確性。

* **Day 24｜模型的競技場**

  * 技術：多模型 LLM 評測。
  * 比喻：水晶球競技場，比試誰能回答得更準確。

* **Day 25｜知識寶典的抄錄**

  * 技術：匯出問答紀錄、報表。
  * 比喻：抄錄成冊，留存於大圖書館。

---

## **第六章：遠征的未來（延伸計畫）**

* **Day 26｜語音的吟唱**

  * 技術：Speech Service（TTS / STT）。
  * 比喻：吟遊詩人用歌聲傳遞知識。

* **Day 27｜影像的幻術**

  * 技術：Image Service。
  * 比喻：幻術師投影圖像，增添冒險的真實感。

* **Day 28｜訂閱的契約**

  * 技術：服務訂閱 / 個人化推薦。
  * 比喻：簽下契約，專屬知識自動送達。

* **Day 29｜跨海的聯盟**

  * 技術：多用戶、多群組協作。
  * 比喻：不同冒險團簽訂盟約，共享知識寶藏。

* **Day 30｜終章．帝國的地圖**

  * 技術：專案回顧、未來願景。
  * 比喻：展開完整地圖，知識帝國已然成形。

---

這樣 30 天的節奏，會從 **基礎建設 → 問答核心 → 前端介面 → 監控測試 → 進階功能 → 未來延伸**，一步步像冒險者擴張版圖。

