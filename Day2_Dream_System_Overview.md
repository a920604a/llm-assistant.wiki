# Day 2｜畫出我的夢想系統：架構圖初探 — 系統藍圖

說好的**整裝待發**，於是，我決定動手把腦袋裡的藍圖畫出來。就像冒險者在出發前，先在地圖上標出必經之地。

我先列出系統的兩大核心區塊：

* Storage Layer：存放 PDF、向量資料和各種中間產物的基地。

* API Layer：負責資料流通與前端互動的橋樑。

這個**藍圖**(系統)還很粗糙，像是未完成的手稿，但依稀讓我看到整個旅程的輪廓：PDF 的抓取流程、向量化、RAG 問答，再到前端展示。每個方塊都像是冒險中的一個**據點**，我必須一一攻略。

程式碼還沒有開始動工，但把腦中的想法具象化成架構圖，就像在未知地圖上標出每個據點，即使未來可能會變化，也讓我多了一分踏實。

這是冒險的第二天——我開始懂得，夢想的系統不是憑空想出來的，而是一步步有憑有據拼湊出的地圖。夢想（系統）從幻想到現實，需要我一步步在地圖上描繪每個據點。

```mermaid
graph LR

User --> Frontend
Frontend --> |API| API
API --> Storage

subgraph API["API Layer"]
Backend
end

subgraph Storage["Storage Layer"]
PDFRepo[(PDF Repository)]
VectorDB[(Vector Database)]
MetaDB[(Metadata / Logs)]
end


```