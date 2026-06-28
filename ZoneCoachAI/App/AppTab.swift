import SwiftUI

enum AppTab: String, CaseIterable, Identifiable {
    case dashboard
    case coach
    case history
    case settings

    var id: String { rawValue }

    @ViewBuilder
    var content: some View {
        switch self {
        case .dashboard:
            DashboardView()
        case .coach:
            CoachView()
        case .history:
            HistoryView()
        case .settings:
            SettingsView()
        }
    }

    var label: Label<Text, Image> {
        switch self {
        case .dashboard:
            Label("Today", systemImage: "gauge.with.dots.needle.67percent")
        case .coach:
            Label("Coach", systemImage: "sparkles")
        case .history:
            Label("History", systemImage: "chart.xyaxis.line")
        case .settings:
            Label("Settings", systemImage: "gearshape")
        }
    }
}
