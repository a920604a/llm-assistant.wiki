# Day 2｜畫出我的夢想系統：架構圖初探 — 系統藍圖

經過昨天的思考，我決定動手把腦袋裡的藍圖畫出來。就像冒險者在出發前，先在地圖上標出必經之地。

我先列出系統的兩大核心區塊：

* Storage Layer：存放 PDF、向量資料和各種中間結果的家。

* API Layer：負責資料流通與前端互動的橋樑。

這個藍圖還很粗糙，像是未完成的手稿，但它讓我看到整個旅程的輪廓：PDF 的抓取流程、向量化、RAG 問答，再到前端展示。每個方塊都像是冒險中的一個據點，我必須一一攻略。

我還沒開始程式碼實作，但光是把想法具體化，心裡就多了幾分踏實感。這是冒險的第二天——我開始懂得，夢想的系統不是憑空想出來的，而是一步步拼湊出的地圖。

```mermaid
graph LR

User --> Frontend

Frontend --> |Api| API
API--> Storage

subgraph API["API Layer"]
Backend
end
subgraph Storage["Storage"]
DB
end

```