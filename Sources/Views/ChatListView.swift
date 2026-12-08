import SwiftUI

struct ChatListView: View {
    @ObservedObject var tdlib = TDLibService.shared
    @ObservedObject var badges = BadgeService.shared
    @State private var searchText: String = ""

    private var filteredChats: [ChatSummary] {
        if searchText.trimmingCharacters(in: .whitespaces).isEmpty {
            return tdlib.chats
        }
        return tdlib.chats.filter { $0.title.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        NavigationStack {
            List(filteredChats) { chat in
                NavigationLink(destination: ChatDetailView(chat: chat)) {
                    HStack(spacing: 12) {
                        Circle()
                            .fill(Color.blue.opacity(0.18))
                            .frame(width: 46, height: 46)
                            .overlay(
                                Text(String(chat.title.prefix(1)).uppercased())
                                    .font(.headline)
                                    .foregroundStyle(.blue)
                            )

                        VStack(alignment: .leading, spacing: 3) {
                            HStack(spacing: 5) {
                                Text(chat.title)
                                    .font(.headline)
                                    .lineLimit(1)

                                if let kind = badges.badge(forTitle: chat.title, userId: chat.peerUserId) {
                                    TelegramBadgeView(kind: kind, size: 16)
                                }
                            }

                            Text(chat.lastMessage.isEmpty ? "Нет сообщений" : chat.lastMessage)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .lineLimit(1)
                        }
                    }
                    .padding(.vertical, 3)
                }
            }
            .listStyle(.plain)
            .searchable(text: $searchText, prompt: "Поиск чатов")
            .navigationTitle("Чаты")
            .refreshable {
                await tdlib.loadChats()
                await badges.fetchFromGitHub()
            }
        }
    }
}
