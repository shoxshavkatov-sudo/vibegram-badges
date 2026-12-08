import SwiftUI

struct TelegramRosetteShape: Shape {
    func path(in rect: CGRect) -> Path {
        let pts: [(CGFloat, CGFloat)] = [
            (1.000, 0.000), (0.820, 0.220), (0.866, 0.500), (0.600, 0.600),
            (0.500, 0.866), (0.220, 0.820), (0.000, 1.000), (-0.220, 0.820),
            (-0.500, 0.866), (-0.600, 0.600), (-0.866, 0.500), (-0.820, 0.220),
            (-1.000, 0.000), (-0.820, -0.220), (-0.866, -0.500), (-0.600, -0.600),
            (-0.500, -0.866), (-0.220, -0.820), (0.000, -1.000), (0.220, -0.820),
            (0.500, -0.866), (0.600, -0.600), (0.866, -0.500), (0.820, -0.220)
        ]
        let cx = rect.midX
        let cy = rect.midY
        let r = min(rect.width, rect.height) * 0.5
        var path = Path()
        for (idx, pt) in pts.enumerated() {
            let p = CGPoint(x: cx + r * pt.0, y: cy + r * pt.1)
            if idx == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        path.closeSubpath()
        return path
    }
}

struct CheckmarkShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + rect.width * 0.28, y: rect.minY + rect.height * 0.53))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.44, y: rect.minY + rect.height * 0.68))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.74, y: rect.minY + rect.height * 0.34))
        return path
    }
}

struct StarBadgeShape: Shape {
    func path(in rect: CGRect) -> Path {
        let pts: [(CGFloat, CGFloat)] = [
            (0.0, -1.0), (0.5878, -0.809), (0.9511, -0.309), (0.9511, 0.309), (0.5878, 0.809),
            (0.0, 1.0), (-0.5878, 0.809), (-0.9511, 0.309), (-0.9511, -0.309), (-0.5878, -0.809)
        ]
        let cx = rect.midX
        let cy = rect.midY
        let outerR = min(rect.width, rect.height) * 0.5
        let innerR = outerR * 0.47
        var path = Path()
        for (idx, pt) in pts.enumerated() {
            let rad = idx % 2 == 0 ? outerR : innerR
            let p = CGPoint(x: cx + rad * pt.0, y: cy + rad * pt.1)
            if idx == 0 { path.move(to: p) } else { path.addLine(to: p) }
        }
        path.closeSubpath()
        return path
    }
}

struct DiamondBadgeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.midY))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.midY))
        path.closeSubpath()
        return path
    }
}

struct CrownBadgeShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX + rect.width * 0.10, y: rect.minY + rect.height * 0.80))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.08, y: rect.minY + rect.height * 0.30))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.32, y: rect.minY + rect.height * 0.52))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.50, y: rect.minY + rect.height * 0.20))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.68, y: rect.minY + rect.height * 0.52))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.92, y: rect.minY + rect.height * 0.30))
        path.addLine(to: CGPoint(x: rect.minX + rect.width * 0.90, y: rect.minY + rect.height * 0.80))
        path.closeSubpath()
        return path
    }
}

struct TelegramBadgeView: View {
    let kind: BadgeKind
    var size: CGFloat = 17

    var body: some View {
        switch kind {
        case .verified:
            ZStack {
                TelegramRosetteShape()
                    .fill(Color(red: 0.20, green: 0.565, blue: 0.925))
                CheckmarkShape()
                    .stroke(Color.white, style: StrokeStyle(lineWidth: size * 0.13, lineCap: .round, lineJoin: .round))
            }
            .frame(width: size, height: size)

        case .botVerified:
            ZStack {
                TelegramRosetteShape()
                    .fill(Color(red: 0.16, green: 0.75, blue: 0.46))
                CheckmarkShape()
                    .stroke(Color.white, style: StrokeStyle(lineWidth: size * 0.13, lineCap: .round, lineJoin: .round))
            }
            .frame(width: size, height: size)

        case .premium:
            StarBadgeShape()
                .fill(
                    LinearGradient(
                        colors: [Color(red: 0.42, green: 0.58, blue: 1.0), Color(red: 0.68, green: 0.42, blue: 0.98)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)

        case .scam:
            Text("SCAM")
                .font(.system(size: size * 0.52, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .background(Color(red: 0.90, green: 0.20, blue: 0.20))
                .clipShape(RoundedRectangle(cornerRadius: 4))

        case .fake:
            Text("FAKE")
                .font(.system(size: size * 0.52, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .background(Color(red: 0.95, green: 0.48, blue: 0.12))
                .clipShape(RoundedRectangle(cornerRadius: 4))

        case .dev:
            ZStack {
                DiamondBadgeShape()
                    .fill(Color(red: 0.35, green: 0.45, blue: 0.98))
                DiamondBadgeShape()
                    .fill(Color.white.opacity(0.35))
                    .padding(size * 0.24)
            }
            .frame(width: size, height: size)

        case .vip:
            CrownBadgeShape()
                .fill(Color(red: 1.0, green: 0.76, blue: 0.10))
                .frame(width: size, height: size)
        }
    }
}
