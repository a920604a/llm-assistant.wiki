## Day 8｜容器魔法：Docker Compose 讓所有服務共舞

今天，我要把這個知識冒險世界組裝起來，讓每個魔法夥伴各司其職，協同作戰。容器就是這場魔法的媒介：每個服務像一個小精靈，各自在 Docker Compose 的網絡中運行，但又能互相通訊。

核心服務分為幾個陣營：

* **儲存陣營**：

  * Qdrant：守護向量寶石的寶庫。
  * PostgreSQL：存放論文資料與元資料的書庫。
  * MinIO：存放 PDF 檔案與中間結果的倉庫。

* **後端陣營**：

  * note-server：負責提供 API 給前端與 Chat。

* **AI 魔法陣營**：

  * Ollama：本地 LLM，負責問答與文本生成。
  * Open-WebUI：給 Ollama 使用者操作界面。

整個系統就像一個舞台，每個容器在 Docker Compose 網絡中起舞，而我只需要一個指令就能啟動所有服務：

```bash
docker-compose up -d
```

下面用 Mermaid 流程圖描述服務之間的互動：

```mermaid
graph LR
    subgraph Storage
        Qdrant
        Postgres
        MinIO
    end

    subgraph Backend
        NoteServer
       
    end

    subgraph AI
        Ollama
        OpenWebUI
    end

    NoteServer -->|存取| Storage
    NoteServer -->|查詢/生成| Ollama
    Ollama -->|回傳答案| NoteServer
```

這一天，我感受到整個系統像活過來了一樣：每個服務自動啟動、互相呼叫，PDF 的存取、向量查詢、問答生成都在背後流暢運行。就像指揮一場魔法交響樂，每個音符都精準落在正確的位置。
