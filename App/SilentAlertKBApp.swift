import SwiftUI

@main
struct SilentAlertKBApp: App {
    var body: some Scene {
        WindowGroup {
            SettingsView()
        }
    }
}

struct SettingsView: View {
    var body: some View {
        NavigationView {
            VStack(alignment: .leading, spacing: 16) {
                Text("SilentAlertKB")
                    .font(.title2).bold()
                Text("Keyboard extension shows a banner ‘кот, тише’ on trigger phrases.")
                    .font(.body)
                Divider()
                Text("Enable keyboard: Settings → General → Keyboard → Keyboards → Add New Keyboard… → SilentAlertKB")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .padding()
            .navigationTitle("Settings")
        }
    }
}

