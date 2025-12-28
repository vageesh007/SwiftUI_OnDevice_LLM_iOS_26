//
//  ChatViewModel.swift
//  Test001
//
//  Created by Vageesh Singh on 06/12/25.
//


import Foundation
import FoundationModels
import Combine

@MainActor
final class ChatViewModel: ObservableObject {

    struct Message {
        let text: String
        let isUser: Bool
    }

    @Published private(set) var messages: [Message] = []
    @Published var isTyping: Bool = false
    @Published var isSending: Bool = false

    private var session: LanguageModelSession!

    private let instructions = """
    You are a friendly barista living inside a pixel-art coffee shop.
    Reply warmly, concisely, and add tiny pixel-style charm.
    """

    // MARK: - Setup
    func start() async {
        session = LanguageModelSession(instructions: instructions)

        messages.append(
            Message(text: "☕ Welcome to the Pixel Café! What can I prepare for you today?", isUser: false)
        )
    }

    // MARK: - Reset
    func resetSession() async {
        messages.removeAll()
        await start()
    }

    // MARK: - Send
    func send(_ text: String) async {
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else { return }

        messages.append(Message(text: text, isUser: true))

        isTyping = true
        isSending = true

        do {
            let response = try await session.respond(
                to: Prompt {
                    text
                }
            )

            messages.append(Message(text: response.content, isUser: false))

        } catch {
            messages.append(Message(text: "Error: \(error.localizedDescription)", isUser: false))
        }

        isTyping = false
        isSending = false
    }
}
