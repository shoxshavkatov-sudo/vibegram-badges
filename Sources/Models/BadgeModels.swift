import Foundation

enum BadgeKind: Int, Codable, CaseIterable, Identifiable {
    case verified = 1
    case premium = 2
    case botVerified = 3
    case scam = 4
    case fake = 5
    case dev = 6
    case vip = 7

    var id: Int { rawValue }

    var title: String {
        switch self {
        case .verified: return "Verified (Синяя галочка)"
        case .premium: return "Premium (Звезда)"
        case .botVerified: return "Bot Verified (Зелёная галочка)"
        case .scam: return "SCAM (Красный бейдж)"
        case .fake: return "FAKE (Оранжевый бейдж)"
        case .dev: return "VibeGram Dev / TON"
        case .vip: return "VIP / Owner"
        }
    }
}

struct BadgeEntry: Codable, Equatable, Identifiable {
    var id: String { "\(n.lowercased())_\(k)" }
    let n: String
    let k: Int
    var uid: Int64?

    var kind: BadgeKind {
        BadgeKind(rawValue: k) ?? .verified
    }
}

struct BadgesPayload: Codable {
    var version: Int
    var badges: [BadgeEntry]
}
