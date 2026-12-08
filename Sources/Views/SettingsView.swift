import SwiftUI

struct SettingsView: View {
    @ObservedObject var tdlib = TDLibService.shared
    @ObservedObject var badges = BadgeService.shared

    var body: some View {
        NavigationStack {
            List {
                if let me = tdlib.currentUser {
                    Section {
                        HStack(spacing: 14) {
                            Circle()
                                .fill(Color.blue.opacity(0.18))
                                .frame(width: 56, height: 56)
                                .overlay(
                                    Text(String(me.firstName.prefix(1)).uppercased())
                                        .font(.title2.bold())
                                        .foregroundStyle(.blue)
                                )
                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 6) {
                                    Text("\(me.firstName) \(me.lastName)".trimmingCharacters(in: .whitespaces))
                                        .font(.headline)
                                    if let kind = badges.badge(forTitle: "\(me.firstName) \(me.lastName)".trimmingCharacters(in: .whitespaces), userId: me.id) {
                                        TelegramBadgeView(kind: kind, size: 17)
                                    }
                                }
                                Text("ID: \(me.id)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }

                if tdlib.isAdmin {
                    Section("Управление") {
                        NavigationLink(destination: AdminPanelView()) {
                            HStack(spacing: 12) {
                                RoundedRectangle(cornerRadius: 7)
                                    .fill(Color.blue)
                                    .frame(width: 29, height: 29)
                                    .overlay(
                                        Image(systemName: "checkmark.seal.fill")
                                            .font(.system(size: 15))
                                            .foregroundStyle(.white)
                                    )
                                Text("Админ-панель")
                                    .font(.body)
                            }
                        }
                    }
                }

                Section("Синхронизация галочек") {
                    HStack {
                        Text("Статус GitHub")
                        Spacer()
                        Text(badges.syncStatus)
                            .foregroundStyle(.secondary)
                    }
                    Button("Обновить галочки с GitHub") {
                        Task { await badges.fetchFromGitHub() }
                    }
                }

                Section {
                    Button(role: .destructive) {
                        Task { await tdlib.logOut() }
                    } label: {
                        Text("Выйти из аккаунта")
                    }
                }
            }
            .navigationTitle("Настройки")
        }
    }
}
