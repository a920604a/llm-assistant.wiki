我幫你把 Day 7 改寫成冒險故事風格的介紹，先專注於「前端大廳與互動」，不提 Chat History 或 Firebase Auth：

---

## Day 7｜打造前端大廳：冒險者的指揮中心

在前六天，我已經完成了 PDF 的抓取、向量化、LLM 整合與 RAG 流程。今天，我要為這場知識冒險打造一個控制中心——前端大廳。

這個大廳是整個系統的門面，也是我與 AI 同伴互動的橋樑。它有幾個主要區塊：

* **DashboardPage**：冒險者的概覽圖，展示收集的論文數量、過去的提問、總提問次數，以及剩餘可用的 Token。這就像地圖上的各個據點，讓我一眼掌握整個旅程進度。

* **ChatPage**：與 AI 的對話空間。每一次問題都是冒險的起點，每個答案都是寶藏的揭示。訊息會依角色分隔，使用者與 AI 各自有自己的顏色方塊，讓整個對話流程清楚可見。

* **其他頁面**：History、Settings 等，提供進一步的操作與設定，像是裝備庫與工具箱，隨時準備應對冒險中的突發狀況。

前端程式碼核心邏輯簡單明瞭，使用 React Router 管理路由，讓不同頁面順暢切換：

```javascript
<Routes>
  <Route path="/login" element={<LoginPage />} />
  <Route path="/" element={<ProtectedRoute><MainLayout /></ProtectedRoute>}>
    <Route index element={<DashboardPage />} />
    <Route path="chat" element={<ChatPage />} />
    <Route path="history" element={<HistoryPage />} />
    <Route path="settings" element={<SettingsPage />} />
  </Route>
  <Route path="*" element={<Navigate to="/" replace />} />
</Routes>
```

Dashboard 中，每個統計卡片都是冒險者的指標：

```javascript
const StatsCard = ({ title, value }) => (
    <div className="bg-white p-4 rounded shadow">
        <h3 className="text-gray-500 text-sm">{title}</h3>
        <p className="text-2xl font-semibold">{value}</p>
    </div>
);
```

而 ChatPage 則提供即時互動：

```javascript
const handleSend = async () => {
    if (!input.trim()) return
    setMessages(prev => [...prev, { role: 'user', content: input }])
    setInput('')
    setLoading(true)

    const res = await ask(input)
    setMessages(prev => [...prev, { role: 'bot', content: res?.reply || '⚠️ 後端沒有回應' }])
    setLoading(false)
}
```

這一天，我感受到整個系統的脈動。前端大廳不只是 UI，而是冒險者的指揮中心，讓我可以從全局掌握知識世界的地圖，與 AI 同伴進行每一次對話，並準備好下一步的探索。

