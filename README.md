# 🍎 iOS 26 On-Device LLM Chat App  
### Built with SwiftUI + Apple Foundation Models

<p align="center">
  <img src="https://img.shields.io/badge/Swift-F05138?style=for-the-badge&logo=swift&logoColor=white"/>
  <img src="https://img.shields.io/badge/SwiftUI-0A84FF?style=for-the-badge&logo=apple&logoColor=white"/>
  <img src="https://img.shields.io/badge/Foundation%20Models-000000?style=for-the-badge&logo=apple&logoColor=white"/>
</p>

## ✨ Key Highlights

🧠 **On-Device Large Language Model (LLM)**  
📱 **Runs 100% Offline**  
🍎 **Uses Apple’s Official Foundation Models (iOS 26+)**  
⚡ **Low-latency Inference**  
🔒 **Privacy-First by Design**  
🎨 **Modern SwiftUI Chat UI**  
🧵 **Async / Await Powered**  

---

## 🧩 Technology Stack

| Tech | Usage |
|----|----|
| 🍎 **iOS 26** | Required OS version |
| 🧠 **Foundation Models** | On-device LLM inference |
| 🎨 **SwiftUI** | Declarative UI |
| ⚙️ **Swift Concurrency** | async / await |
| 🧩 **Prompt API** | Structured prompting |
| 📱 **Apple Silicon** | Neural acceleration |

---

## 🧠 What Makes This App Special?

🚫 No cloud calls  
🚫 No OpenAI / Gemini / third-party APIs  
🚫 No API keys  
🚫 No data leaving the device  

✅ Apple-native AI  
✅ Offline by default  
✅ System-managed model lifecycle  
✅ Production-grade approach  

> **This is how Apple wants AI apps to be built on iOS.**

---

## 🔄 App Flow (Prompt → Answer)

```
User Input ✍️
     ↓
Foundation Model Session 🤖
     ↓
On-Device Inference 🧠
     ↓
AI Response 💬
     ↓
SwiftUI Chat Update 📱
```

---

## 💬 Core LLM Interaction (Swift)

```swift
func sendMessage() async {
    guard let session else { return }

    let message = userMessage.trimmingCharacters(in: .whitespaces)
    guard !message.isEmpty else { return }

    chatLog.append(
        ChatBubbleModel(
            id: UUID(),
            text: message,
            isUser: true
        )
    )

    userMessage = ""

    do {
        let response = try await session.respond(
            to: Prompt { message }
        )

        chatLog.append(
            ChatBubbleModel(
                id: UUID(),
                text: response.content,
                isUser: false
            )
        )
    } catch {
        chatLog.append(
            ChatBubbleModel(
                id: UUID(),
                text: "⚠️ \(error.localizedDescription)",
                isUser: false
            )
        )
    }
}
```

---

## 📦 Model Handling & App Size

📍 **Model Storage**  
➡️ Managed securely by iOS  
➡️ Not bundled manually in the app  

📏 **App Size**  
➡️ Lightweight IPA  
➡️ Model handled by system when needed  

🔐 **Privacy**  
➡️ Prompts never leave the device  
➡️ No logging, no tracking  

---

## 🎨 UI Overview

💬 Chat-style conversation  
⌨️ Persistent input bar  
📜 Smooth auto-scrolling  
🌗 Native Dark Mode support  
✨ iOS-style animations  

---

## 🚀 Supported Features

✅ Offline AI chat  
✅ Real-time responses  
✅ Native SwiftUI state updates  
✅ Apple-style UX  
✅ Zero configuration  

---

## 🛑 Limitations (By Design)

❌ No internet usage  
❌ No server-side inference  
❌ No cloud fallback  

> This app intentionally showcases **pure on-device intelligence**.

---

## 👨‍💻 Developer

### 👋 Vageesh Singh

💼 **Software Developer**  
📱 iOS (SwiftUI)  
☕ Java  
🌱 Spring Boot  
🧠 On-device AI & LLMs  

🎯 Focus Areas:
- Apple-native architectures
- Offline-first mobile apps
- Clean, scalable SwiftUI code
- Modern iOS AI workflows

---

## ⭐ Why This Project Matters

🔮 iOS AI is moving **on-device**  
🔒 Privacy is the default  
⚡ Performance is instant  
🍎 Apple controls the full stack  

This project is a **practical demonstration of the future of iOS AI apps**.

---

## ❤️ Final Words

If you’re exploring:
- iOS 26 AI
- Apple Foundation Models
- Offline LLMs
- SwiftUI + AI integration  

👉 **This project is for you.**

⭐ Star the repo if you like it  
🤝 Connect to collaborate  
🚀 Build the future of iOS AI

---

🍎 Built for iOS 26  
🧠 Powered by Apple Foundation Models  
📱 Designed with SwiftUI  
🔒 Offline. Private. Fast.
