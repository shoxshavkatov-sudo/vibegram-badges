import SwiftUI

struct AuthView: View {
    @ObservedObject var tdlib = TDLibService.shared

    @State private var phone: String = ""
    @State private var code: String = ""
    @State private var password: String = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "paperplane.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 84, height: 84)
                    .foregroundStyle(.blue)

                VStack(spacing: 6) {
                    Text("VibeGram")
                        .font(.largeTitle.bold())
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }

                Group {
                    switch tdlib.authStep {
                    case .loading:
                        ProgressView("Подключение к Telegram...")
                            .padding()

                    case .phoneNumber:
                        VStack(spacing: 12) {
                            TextField("+998 90 123 45 67", text: $phone)
                                .keyboardType(.phonePad)
                                .textFieldStyle(.roundedBorder)
                            Button {
                                Task { await tdlib.sendPhoneNumber(phone) }
                            } label: {
                                Text("Продолжить")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(phone.trimmingCharacters(in: .whitespaces).isEmpty || tdlib.isBusy)
                        }

                    case .code:
                        VStack(spacing: 12) {
                            TextField("Код из Telegram / SMS", text: $code)
                                .keyboardType(.numberPad)
                                .textFieldStyle(.roundedBorder)
                            Button {
                                Task { await tdlib.sendCode(code) }
                            } label: {
                                Text("Войти")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(code.trimmingCharacters(in: .whitespaces).isEmpty || tdlib.isBusy)
                        }

                    case .password(let hint):
                        VStack(spacing: 12) {
                            if !hint.isEmpty {
                                Text("Подсказка: \(hint)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            SecureField("Облачный пароль (2FA)", text: $password)
                                .textFieldStyle(.roundedBorder)
                            Button {
                                Task { await tdlib.sendPassword(password) }
                            } label: {
                                Text("Подтвердить")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(password.isEmpty || tdlib.isBusy)
                        }

                    case .ready:
                        EmptyView()
                    }
                }
                .padding(.horizontal, 28)

                if let err = tdlib.errorMessage, !err.isEmpty {
                    Text(err)
                        .font(.footnote)
                        .foregroundStyle(.red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                }

                Spacer()
            }
            .navigationBarHidden(true)
        }
    }

    private var subtitle: String {
        switch tdlib.authStep {
        case .loading: return "Инициализация TDLib..."
        case .phoneNumber: return "Введите номер телефона для входа в Telegram"
        case .code: return "Введите код подтверждения"
        case .password: return "Введите пароль двухэтапной аутентификации"
        case .ready: return ""
        }
    }
}
