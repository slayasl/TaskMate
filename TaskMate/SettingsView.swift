import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("About") {
                    LabeledContent("App", value: "TaskMate")
                    LabeledContent("Tech", value: "SwiftUI + MVVM")
                    LabeledContent("Persistence", value: "UserDefaults (Codable)")
                    LabeledContent("Networking", value: "URLSession (REST)")
                }

                Section("Tip") {
                    Text("For defense: demonstrate CRUD + persistence by restarting the app, and show API loading/error.")
                        .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Settings")
        }
    }
}