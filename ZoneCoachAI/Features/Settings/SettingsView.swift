import SwiftUI
import ZoneCoachAIShared

struct SettingsView: View {
    @State private var aiCoachingEnabled = false
    @State private var healthState: HealthAuthorizationState = .notDetermined
    private let health = HealthKitManager()

    var body: some View {
        Form {
            Section("Health") {
                HStack {
                    Text("HealthKit")
                    Spacer()
                    Text(label(for: healthState))
                        .foregroundStyle(.secondary)
                }

                Button("Request Health Access") {
                    Task { await requestHealth() }
                }
            }

            Section("AI Coach") {
                Toggle("Enable external AI coaching", isOn: $aiCoachingEnabled)
                Text("When off, coaching stays local. When on, future production builds should send only the minimum training context through a secure backend.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .navigationTitle("Settings")
        .task {
            healthState = await health.authorizationState()
        }
    }

    private func label(for state: HealthAuthorizationState) -> String {
        switch state {
        case .unavailable: "Unavailable"
        case .notDetermined: "Not set"
        case .sharingDenied: "Denied"
        case .sharingAuthorized: "Authorized"
        }
    }

    @MainActor
    private func requestHealth() async {
        healthState = (try? await health.requestAuthorization()) ?? .sharingDenied
    }
}
