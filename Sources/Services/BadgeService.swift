import Foundation
import SwiftUI

@MainActor
final class BadgeService: ObservableObject {
    static let shared = BadgeService()

    @Published var entries: [BadgeEntry] = []
    @Published var syncStatus: String = "локально"
    @Published var isSyncing: Bool = false

    @AppStorage("vg_gh_repo") var repo: String = "shoxshavkatov-sudo/vibegram-badges"
    @AppStorage("vg_gh_branch") var branch: String = "main"
    @AppStorage("vg_gh_path") var filePath: String = "badges.json"
    @AppStorage("vg_gh_token") var token: String = ""

    private let localKey = "vg_local_badges_v1"

    private init() {
        loadLocal()
        Task { await fetchFromGitHub() }
    }

    func badge(forTitle title: String, userId: Int64? = nil) -> BadgeKind? {
        if let uid = userId, let match = entries.last(where: { $0.uid == uid }) {
            return match.kind
        }
        let clean = title.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !clean.isEmpty else { return nil }
        return entries.last(where: { $0.n.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == clean })?.kind
    }

    func setBadge(name: String, kind: BadgeKind, userId: Int64? = nil) {
        let trimmed = name.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        entries.removeAll { $0.n.caseInsensitiveCompare(trimmed) == .orderedSame }
        entries.append(BadgeEntry(n: trimmed, k: kind.rawValue, uid: userId))
        saveLocal()
    }

    func removeBadge(name: String) {
        entries.removeAll { $0.n.caseInsensitiveCompare(name) == .orderedSame }
        saveLocal()
    }

    func clearAll() {
        entries.removeAll()
        saveLocal()
    }

    func buildJSONString() -> String {
        let payload = BadgesPayload(version: 1, badges: entries)
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        guard let data = try? encoder.encode(payload), let str = String(data: data, encoding: .utf8) else {
            return "{\"version\":1,\"badges\":[]}"
        }
        return str
    }

    func fetchFromGitHub() async {
        guard !repo.isEmpty, !filePath.isEmpty else { return }
        guard let url = URL(string: "https://raw.githubusercontent.com/\(repo)/\(branch)/\(filePath)") else { return }
        isSyncing = true
        defer { isSyncing = false }

        var req = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 15)
        req.setValue("no-cache", forHTTPHeaderField: "Cache-Control")
        do {
            let (data, resp) = try await URLSession.shared.data(for: req)
            let code = (resp as? HTTPURLResponse)?.statusCode ?? 0
            guard code == 200 else {
                syncStatus = "HTTP \(code)"
                return
            }
            if let payload = try? JSONDecoder().decode(BadgesPayload.self, from: data) {
                entries = payload.badges
            } else if let arr = try? JSONDecoder().decode([BadgeEntry].self, from: data) {
                entries = arr
            } else {
                syncStatus = "неверный JSON"
                return
            }
            saveLocal()
            syncStatus = "OK (\(entries.count))"
        } catch {
            syncStatus = "ошибка сети"
        }
    }

    func publishToGitHub() async -> String {
        let cleanToken = token.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanToken.isEmpty else {
            return "Укажите GitHub PAT Token в настройках выше."
        }
        guard let apiURL = URL(string: "https://api.github.com/repos/\(repo)/contents/\(filePath)") else {
            return "Неверный адрес репозитория."
        }
        isSyncing = true
        defer { isSyncing = false }

        var existingSHA: String? = nil
        if let getURL = URL(string: "https://api.github.com/repos/\(repo)/contents/\(filePath)?ref=\(branch)") {
            var getReq = URLRequest(url: getURL)
            getReq.setValue("Bearer \(cleanToken)", forHTTPHeaderField: "Authorization")
            getReq.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
            if let (d, _) = try? await URLSession.shared.data(for: getReq),
               let json = try? JSONSerialization.jsonObject(with: d) as? [String: Any],
               let sha = json["sha"] as? String {
                existingSHA = sha
            }
        }

        let jsonStr = buildJSONString()
        let b64 = Data(jsonStr.utf8).base64EncodedString()
        var body: [String: Any] = [
            "message": "Update VibeGram badges via Swift Admin Panel",
            "content": b64,
            "branch": branch
        ]
        if let sha = existingSHA { body["sha"] = sha }

        var putReq = URLRequest(url: apiURL)
        putReq.httpMethod = "PUT"
        putReq.setValue("Bearer \(cleanToken)", forHTTPHeaderField: "Authorization")
        putReq.setValue("application/vnd.github+json", forHTTPHeaderField: "Accept")
        putReq.setValue("application/json", forHTTPHeaderField: "Content-Type")
        putReq.httpBody = try? JSONSerialization.data(withJSONObject: body)

        do {
            let (_, resp) = try await URLSession.shared.data(for: putReq)
            let code = (resp as? HTTPURLResponse)?.statusCode ?? 0
            if code == 200 || code == 201 {
                syncStatus = "опубликовано"
                return "badges.json успешно обновлён на GitHub."
            } else {
                return "GitHub вернул код \(code). Проверьте токен и репозиторий."
            }
        } catch {
            return "Ошибка сети: \(error.localizedDescription)"
        }
    }

    private func loadLocal() {
        guard let data = UserDefaults.standard.data(forKey: localKey),
              let saved = try? JSONDecoder().decode([BadgeEntry].self, from: data) else { return }
        entries = saved
    }

    private func saveLocal() {
        guard let data = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(data, forKey: localKey)
    }
}
