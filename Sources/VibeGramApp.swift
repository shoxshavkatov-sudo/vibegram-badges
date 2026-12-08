import SwiftUI

@main
struct VibeGramApp: App {
    @ObservedObject var tdlib = TDLibService.shared

    var body: some Scene {
        WindowGroup {
            if tdlib.authStep == .ready {
                TabView {
                    ChatListView()
                        .tabItem {
                            Label("Чаты", systemImage: "message.fill")
                        }
                    SettingsView()
                        .tabItem {
                            Label("Настройки", systemImage: "gearshape.fill")
                        }
                }
            } else {
                AuthView()
            }
        }
    }
}
