import Foundation
import TDLibKit

enum AuthStep: Equatable {
    case loading
    case phoneNumber
    case code
    case password(hint: String)
    case ready
}

struct ChatSummary: Identifiable, Equatable {
    let id: Int64
    var title: String
    var lastMessage: String
    var peerUserId: Int64?
    var isOfficialVerified: Bool
    var isOfficialPremium: Bool
    var isOfficialScam: Bool
    var isOfficialFake: Bool
}

struct MessageItem: Identifiable, Equatable {
    let id: Int64
    let isOutgoing: Bool
    let text: String
    let date: Int
}

@MainActor
final class TDLibService: ObservableObject {
    static let shared = TDLibService()

    static let adminUserId: Int64 = 8305280978
    private let apiId = 34555815
    private let apiHash = "7e740ec6eccfebd4943bc8671eed6315"

    @Published var authStep: AuthStep = .loading
    @Published var errorMessage: String?
    @Published var isBusy: Bool = false
    @Published var currentUser: User?
    @Published var chats: [ChatSummary] = []
    @Published var messagesByChat: [Int64: [MessageItem]] = [:]

    var isAdmin: Bool {
        currentUser?.id == Self.adminUserId
    }

    private let manager = TDLibClientManager()
    private var client: TDLibClient!
    private var chatMap: [Int64: ChatSummary] = [:]

    private init() {
        client = manager.createClient { [weak self] data, client in
            guard let self else { return }
            do {
                let update = try client.decoder.decode(Update.self, from: data)
                Task { @MainActor in
                    self.handle(update: update)
                }
            } catch {
                // Ignore unhandled update decoding nuances
            }
        }
        _ = try? client.execute(query: DTO(SetLogVerbosityLevel(newVerbosityLevel: 1)))
    }

    private func handle(update: Update) {
        switch update {
        case .updateAuthorizationState(let stateUpdate):
            handleAuthState(stateUpdate.authorizationState)

        case .updateNewChat(let newChat):
            let c = newChat.chat
            let summary = makeSummary(from: c)
            chatMap[c.id] = summary
            rebuildSortedChats()

        case .updateChatLastMessage(let upd):
            if var existing = chatMap[upd.chatId] {
                existing.lastMessage = extractText(from: upd.lastMessage)
                chatMap[upd.chatId] = existing
                rebuildSortedChats()
            }

        case .updateChatTitle(let upd):
            if var existing = chatMap[upd.chatId] {
                existing.title = upd.title
                chatMap[upd.chatId] = existing
                rebuildSortedChats()
            }

        case .updateNewMessage(let msgUpd):
            let m = msgUpd.message
            let item = MessageItem(
                id: m.id,
                isOutgoing: m.isOutgoing,
                text: extractText(from: m),
                date: m.date
            )
            var list = messagesByChat[m.chatId] ?? []
            if !list.contains(where: { $0.id == item.id }) {
                list.append(item)
                list.sort { $0.date < $1.date }
                messagesByChat[m.chatId] = list
            }

        default:
            break
        }
    }

    private func handleAuthState(_ state: AuthorizationState) {
        switch state {
        case .authorizationStateWaitTdlibParameters:
            authStep = .loading
            Task { await sendTdlibParameters() }
        case .authorizationStateWaitPhoneNumber:
            authStep = .phoneNumber
        case .authorizationStateWaitCode:
            authStep = .code
        case .authorizationStateWaitPassword(let info):
            authStep = .password(hint: info.passwordHint)
        case .authorizationStateReady:
            authStep = .ready
            Task {
                await fetchMe()
                await loadChats()
            }
        case .authorizationStateLoggingOut:
            authStep = .loading
        case .authorizationStateClosed:
            authStep = .loading
        default:
            break
        }
    }

    private func sendTdlibParameters() async {
        let docs = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let dbDir = docs.appendingPathComponent("tdlib_db").path
        let filesDir = docs.appendingPathComponent("tdlib_files").path
        do {
            _ = try await client.setTdlibParameters(
                apiHash: apiHash,
                apiId: apiId,
                applicationVersion: "1.0.0",
                databaseDirectory: dbDir,
                databaseEncryptionKey: Data(),
                deviceModel: "iPhone",
                filesDirectory: filesDir,
                systemLanguageCode: Locale.current.language.languageCode?.identifier ?? "ru",
                systemVersion: "iOS",
                useChatInfoDatabase: true,
                useFileDatabase: true,
                useMessageDatabase: true,
                useSecretChats: false,
                useTestDc: false
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func sendPhoneNumber(_ phone: String) async {
        errorMessage = nil
        isBusy = true
        defer { isBusy = false }
        do {
            _ = try await client.setAuthenticationPhoneNumber(
                phoneNumber: phone,
                settings: nil
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func sendCode(_ code: String) async {
        errorMessage = nil
        isBusy = true
        defer { isBusy = false }
        do {
            _ = try await client.checkAuthenticationCode(code: code)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func sendPassword(_ password: String) async {
        errorMessage = nil
        isBusy = true
        defer { isBusy = false }
        do {
            _ = try await client.checkAuthenticationPassword(password: password)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func fetchMe() async {
        do {
            currentUser = try await client.getMe()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadChats() async {
        do {
            let res = try await client.getChats(chatList: .chatListMain, limit: 50)
            for chatId in res.chatIds {
                if let c = try? await client.getChat(chatId: chatId) {
                    chatMap[c.id] = makeSummary(from: c)
                }
            }
            rebuildSortedChats()
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func loadHistory(chatId: Int64) async {
        do {
            let res = try await client.getChatHistory(
                chatId: chatId,
                fromMessageId: 0,
                limit: 50,
                offset: 0,
                onlyLocal: false
            )
            let items = res.messages.compactMap { m -> MessageItem? in
                MessageItem(id: m.id, isOutgoing: m.isOutgoing, text: extractText(from: m), date: m.date)
            }.sorted { $0.date < $1.date }
            messagesByChat[chatId] = items
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func sendMessage(chatId: Int64, text: String) async {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        let formatted = FormattedText(entities: [], text: trimmed)
        let content = InputMessageContent.inputMessageText(
            InputMessageText(clearDraft: true, linkPreviewOptions: nil, text: formatted)
        )
        do {
            _ = try await client.sendMessage(
                chatId: chatId,
                inputMessageContent: content,
                options: nil,
                replyMarkup: nil,
                replyTo: nil,
                topicId: nil
            )
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    func logOut() async {
        _ = try? await client.logOut()
        chatMap.removeAll()
        chats.removeAll()
        messagesByChat.removeAll()
        currentUser = nil
    }

    private func makeSummary(from chat: Chat) -> ChatSummary {
        var peerUserId: Int64? = nil
        if case .chatTypePrivate(let p) = chat.type {
            peerUserId = p.userId
        }
        return ChatSummary(
            id: chat.id,
            title: chat.title,
            lastMessage: extractText(from: chat.lastMessage),
            peerUserId: peerUserId,
            isOfficialVerified: false,
            isOfficialPremium: false,
            isOfficialScam: false,
            isOfficialFake: false
        )
    }

    private func rebuildSortedChats() {
        chats = Array(chatMap.values).sorted { $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending }
    }

    private func extractText(from message: Message?) -> String {
        guard let message else { return "" }
        switch message.content {
        case .messageText(let t):
            return t.text.text
        case .messagePhoto(let p):
            return p.caption.text.isEmpty ? "[Фото]" : p.caption.text
        case .messageVideo(let v):
            return v.caption.text.isEmpty ? "[Видео]" : v.caption.text
        case .messageVoiceNote:
            return "[Голосовое сообщение]"
        case .messageSticker(let s):
            return "[Стикер \(s.sticker.emoji)]"
        case .messageDocument(let d):
            return "[Файл \(d.document.fileName)]"
        default:
            return "[Сообщение]"
        }
    }
}
