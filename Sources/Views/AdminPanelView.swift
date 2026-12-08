import SwiftUI
import UIKit

struct AdminPanelView: View {
    @ObservedObject var badges = BadgeService.shared

    @State private var targetName: String = ""
    @State private var targetUserId: String = ""
    @State private var alertMessage: String?

    var body: some View {
        Form {
            Section("Выдать галочку или бейдж") {
                TextField("Имя (как отображается в чате)", text: $targetName)
                    .autocorrectionDisabled()
                TextField("User ID (необязательно)", text: $targetUserId)
                    .keyboardType(.numberPad)

                ForEach(BadgeKind.allCases) { kind in
                    Button {
                        let uid = Int64(targetUserId.trimmingCharacters(in: .whitespaces))
                        badges.setBadge(name: targetName, kind: kind, userId: uid)
                        targetName = ""
                        targetUserId = ""
                    } label: {
                        HStack(spacing: 12) {
                            TelegramBadgeView(kind: kind, size: 20)
                            Text(kind.title)
                                .foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "plus.circle")
                                .foregroundStyle(.blue)
                        }
                    }
                    .disabled(targetName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }

            Section("Выданные галочки (\(badges.entries.count))") {
                if badges.entries.isEmpty {
                    Text("Список пуст")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(badges.entries) { entry in
                        HStack(spacing: 12) {
                            TelegramBadgeView(kind: entry.kind, size: 18)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(entry.n)
                                    .font(.body)
                                if let uid = entry.uid {
                                    Text("ID: \(uid)")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }
                            }
                            Spacer()
                            Button(role: .destructive) {
                                badges.removeBadge(name: entry.n)
                            } label: {
                                Text("Снять")
                                    .font(.subheadline)
                            }
                        }
                    }
                }
            }

            Section("GitHub Sync (\(badges.syncStatus))") {
                TextField("owner/repo", text: $badges.repo)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                TextField("Файл (badges.json)", text: $badges.filePath)
                    .autocorrectionDisabled()
                    .textInputAutocapitalization(.never)
                SecureField("GitHub PAT Token (ghp_...)", text: $badges.token)

                Button {
                    Task {
                        alertMessage = await badges.publishToGitHub()
                    }
                } label: {
                    Label("Опубликовать на GitHub", systemImage: "arrow.up.circle.fill")
                }
                .disabled(badges.isSyncing)

                Button {
                    Task {
                        await badges.fetchFromGitHub()
                        alertMessage = "Статус: \(badges.syncStatus)"
                    }
                } label: {
                    Label("Скачать с GitHub", systemImage: "arrow.down.circle")
                }
                .disabled(badges.isSyncing)

                Button {
                    UIPasteboard.general.string = badges.buildJSONString()
                    alertMessage = "JSON скопирован в буфер обмена."
                } label: {
                    Label("Скопировать JSON", systemImage: "doc.on.doc")
                }
            }

            Section {
                Button(role: .destructive) {
                    badges.clearAll()
                } label: {
                    Text("Очистить весь список")
                }
            }
        }
        .navigationTitle("Админ-панель")
        .alert("VibeAdmin", isPresented: Binding(
            get: { alertMessage != nil },
            set: { if !$0 { alertMessage = nil } }
        )) {
            Button("OK", role: .cancel) { alertMessage = nil }
        } message: {
            Text(alertMessage ?? "")
        }
    }
}
