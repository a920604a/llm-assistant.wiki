## 分片 + 索引

昨天，我才剛在 PDF 海洋捕獲到第一批寶藏。今天，我要施展文字魔法，將那些沉睡在 PDF 裡的知識轉成可搜尋的向量。這就像把海上的小島拆解成寶石，再放進魔法地圖裡，方便日後快速尋找。

每篇論文都有許多章節、段落，直接丟進資料庫或向量庫毫無效率。於是，我寫下了 chunk_text 函數，把長文本切成一塊塊的小碎片，保留一些重疊，確保每一塊知識都能被捕捉到。

接著，我設計 qdrant_index_task，把每個 chunk 都轉成向量，連同 metadata 一起上傳到 Qdrant。這就像把每顆寶石鑲入地圖，形成可搜尋的魔法陣。

```python
# 文字切分
def chunk_text(
    text: str, chunk_size: int = CHUNK_SIZE, overlap: int = CHUNK_OVERLAP
) -> List[str]:
    chunks = []
    start = 0
    text_length = len(text)
    while start < text_length:
        end = start + chunk_size
        chunk = text[start:end]
        chunks.append(chunk)
        start = end - overlap
        if start < 0:
            start = 0
        if start >= text_length:
            break
    return chunks

```
每一步都小心翼翼：先下載 PDF，再抽取文字，再切分 chunk，最後轉向量並上傳 Qdrant。這過程就像完成一個個小法術，累積起來，整個知識地圖才完整。
```python
@task(name="Qdrant Index Task")
def qdrant_index_task(papers: List[ArxivPaper]):
    points: List[models.PointStruct] = []
    idx = 0
    batch_points: List[models.PointStruct] = []

    textExtractor = TextExtractor()

    for paper in papers:
        buffer = io.BytesIO()
        s3_client.download_fileobj(
            MINIO_BUCKET, f"{paper.arxiv_id}/{paper.arxiv_id}.pdf", buffer
        )
        buffer.seek(0)
        sections, all_text = textExtractor.extract(buffer)

        text = "\n".join(all_text)
        if not text:
            continue

        metadata = {
            "arxiv_id": paper.arxiv_id,
            "abstract": paper.abstract,
            "title": paper.title,
            "authors": paper.authors,
            "categories": paper.categories,
            "published_date": paper.published_date,
        }

        chunks = chunk_text(text)
        for chunk_idx, chunk in enumerate(chunks):
            vector = get_embedding(chunk)
            payload = {**metadata, "text": chunk, "chunk_idx": chunk_idx}
            points.append(models.PointStruct(id=idx, vector=vector, payload=payload))
            idx += 1

            if len(batch_points) >= QDRANT_BATCH_SIZE:
                qdrant_client.upsert(collection_name=COLLECTION_NAME, points=batch_points)
                logger.info(f"✅ 上傳 batch {len(batch_points)} points 到 Qdrant")
                batch_points = []

    if batch_points:
        qdrant_client.upsert(collection_name=COLLECTION_NAME, points=batch_points)
        logger.info(f"✅ 上傳最後 batch {len(batch_points)} points 到 Qdrant")
    else:
        logger.info("⚠️ 無可上傳的 papers 到 Qdrant")

    return len(points)

```