//
//  ContentView4.swift
//  Test001
//
//  Created by Vageesh Singh on 06/12/25.
//

import SwiftUI
import FoundationModels

struct ContentView3: View {
    @State private var userMessage: String = ""
    @State private var chatLog: [ChatBubbleModel] = []
    @State private var session: LanguageModelSession? = nil

    var body: some View {
        ZStack {
            LinearGradient(colors: [.red, .black], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Text("On Device LLM")
                    .foregroundColor(.white)
                    .font(.largeTitle.bold())

                // MARK: - Messages Scroll
                ScrollViewReader { proxy in
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(chatLog) { msg in
                                ChatBubbleView(message: msg)
                                    .id(msg.id)
                            }
                            .padding(.horizontal)
                            .padding(.top, 8)
                        }
                    }
                    .onChange(of: chatLog.count) { _ in
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                            withAnimation(.easeOut(duration: 0.25)) {
                                proxy.scrollTo(chatLog.last?.id, anchor: .bottom)
                            }
                        }
                    }
                }

                Divider()

                // MARK: - Input Bar
                HStack(spacing: 10) {
                    TextField("Message", text: $userMessage, axis: .vertical)
                        .padding(12)
                        .background(Color(.systemGray6))
                        .cornerRadius(20)
                        .lineLimit(4)

                    Button(action: {
                        Task { await sendMessage() }
                    }) {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(.white)
                            .padding(12)
                            .background(Color.blue)
                            .clipShape(Circle())
                    }
                    .disabled(userMessage.trimmingCharacters(in: .whitespaces).isEmpty)
                }
                .padding(.horizontal)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.3))
            }
        }
        .navigationTitle("Dexter")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            setupSession()
        }
    }

    // MARK: - Setup session
    func setupSession() {
        session = LanguageModelSession(
            instructions: """
            Your name is Dexter, a highly intelligent and helpful assistant.
            Answer everything possible.
            Use sticker emojies and all.
            Serve your master well.
            """
        )
    }

    // MARK: - Send Message
    func sendMessage() async {
        guard let session else { return }

        let message = userMessage.trimmingCharacters(in: .whitespaces)
        guard !message.isEmpty else { return }

        chatLog.append(ChatBubbleModel(id: UUID(), text: message, isUser: true))
        userMessage = ""

        // placeholder bubble for AI
        let bubbleID = UUID()
        chatLog.append(ChatBubbleModel(id: bubbleID, text: "", isUser: false))

        do {
            let response = try await session.respond(
                to: Prompt { message }
            )

            let fullText = response.content
            var animatedText = ""

            guard let index = chatLog.firstIndex(where: { $0.id == bubbleID }) else { return }
            let useLetterByLetter = true
            let useWordByWord = false

            if useLetterByLetter {
                for char in fullText {
                    animatedText.append(char)
                    chatLog[index].text = animatedText
                    try? await Task.sleep(nanoseconds: 30_000_000) 
                }
                return
            }

            if useWordByWord {
                let words = fullText.split(separator: " ").map(String.init)
                for word in words {
                    animatedText += (animatedText.isEmpty ? "" : " ") + word
                    chatLog[index].text = animatedText
                    try? await Task.sleep(nanoseconds: 120_000_000)
                }
                return
            }
            chatLog[index].text = fullText

        } catch {
            chatLog.append(ChatBubbleModel(id: UUID(), text: "Error: \(error.localizedDescription)", isUser: false))
        }
    }
}

// MARK: - Message Model
struct ChatBubbleModel: Identifiable, Hashable {
    let id: UUID
    var text: String
    let isUser: Bool
}

// MARK: - Chat Bubble View
struct ChatBubbleView: View {
    let message: ChatBubbleModel

    var body: some View {
        HStack {
            if message.isUser { Spacer() }

            Text(message.text)
                .font(.system(size: 16, weight: .semibold))
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(message.isUser ? Color.blue : Color(.systemGray5))
                .foregroundColor(message.isUser ? .white : .black)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .frame(maxWidth: UIScreen.main.bounds.width * 0.7,
                       alignment: message.isUser ? .trailing : .leading)

            if !message.isUser { Spacer() }
        }
        .transition(.move(edge: message.isUser ? .trailing : .leading))
    }
}
