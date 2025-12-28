import SwiftUI
import FoundationModels

struct ContentView2: View {
    @State private var userMessage: String = ""
    @State private var chatLog: [String] = []
    
    @State private var session: LanguageModelSession? = nil
    
    var body: some View {
        VStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(chatLog, id: \.self) { msg in
                        Text(msg)
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(msg.starts(with: "You:") ? Color.blue.opacity(0.2) : Color.green.opacity(0.2))
                            .cornerRadius(10)
                    }
                }
                .padding()
            }
            
            HStack {
                TextField("Ask anything...", text: $userMessage)
                    .textFieldStyle(.roundedBorder)
                
                Button("Send") {
                    Task { await sendMessage() }
                }
                .padding(.horizontal)
                .background(.blue)
                .foregroundStyle(Color.white)
                .font(Font.headline.bold())
                .cornerRadius(10)
            }
            .padding()
        }
        .onAppear {
            setupSession()
        }
    }
    
    func setupSession() {
        session = LanguageModelSession(
            instructions: """
            You are a geni.
            You do the tasks like magic.
            You will serve your master accordingly.
            """
        )
    }

    func sendMessage() async {
        guard let session else { return }
        let message = userMessage.trimmingCharacters(in: .whitespaces)
        guard !message.isEmpty else { return }
        
        chatLog.append("You: \(message)")
        userMessage = ""
        
        do {
            let response = try await session.respond(to: message)
            chatLog.append("Dexter: \(response.content)")
        } catch {
            chatLog.append("Error: \(error.localizedDescription)")
        }
    }
}
