```mermaid
graph LR
    subgraph Storage
        Qdrant
        Postgres
        MinIO
    end

    subgraph Backend
        NoteServer
        MCPClient
    end

    subgraph AI
        Ollama
        OpenWebUI
    end

    NoteServer -->|存取| Storage
    MCPClient -->|呼叫| NoteServer
    NoteServer -->|查詢/生成| Ollama
    Ollama -->|回傳答案| NoteServer


```