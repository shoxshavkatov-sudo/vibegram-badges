import SwiftUI

struct ChatDetailView: View {
    let chat: ChatSummary
    @ObservedObject var tdlib = TDLibService.shared
    @ObservedObject var badges = BadgeService.shared
    @State private var inputText: String = ""

    private var messages: [MessageItem] {
        tdlib.messagesByChat[chat.id] ?? []
    }

    var body: some View {
        VStack(spacing: 0) {
            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 8) {
                        ForEach(messages) { msg in
                            HStack {
                                if msg.isOutgoing { Spacer(minLength: 48) }
                                Text(msg.text)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 8)
                                    .background(msg.isOutgoing ? Color.blue : Color(.secondarySystemBackground))
                                    .foregroundStyle(msg.isOutgoing ? Color.white : Color.primary)
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                if !msg.isOutgoing { Spacer(minLength: 48) }
                            }
                            .id(msg.id)
                        }
                    }
                    .padding()
                }
                .onChange(of: messages.count) { _ in
                    if let last = messages.last {
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
            }

            Divider()

            HStack(spacing: 10) {
                TextField("Сообщение...", text: $inputText)
                    .textFieldStyle(.roundedBorder)

                Button {
                    let text = inputText
                    inputText = ""
                    Task { await tdlib.sendMessage(chatId: chat.id, text: text) }
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                }
                .disabled(inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemBackground))
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                HStack(spacing: 5) {
                    Text(chat.title)
                        .font(.headline)
                        .lineLimit(1)
                    if let kind = badges.badge(forTitle: chat.title, userId: chat.peerUserId) {
                        TelegramBadgeView(kind: kind, size: 16)
                    }
                }
            }
        }
        .task {
            await tdlib.loadHistory(chatId: chat.id)
        }
    }
}
