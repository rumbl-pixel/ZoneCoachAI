import SwiftUI

struct WatchWorkoutView: View {
    @State private var manager = WorkoutSessionManager()

    var body: some View {
        TimelineView(.periodic(from: .now, by: 1)) { context in
            VStack(spacing: 10) {
                Text(manager.status.coachingLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(statusColor)
                    .multilineTextAlignment(.center)

                Text("\(manager.heartRate)")
                    .font(.system(size: 54, weight: .bold, design: .rounded))
                    .monospacedDigit()
                    .foregroundStyle(statusColor)

                Text("\(manager.zone.lowerBound)-\(manager.zone.upperBound) bpm")
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(manager.elapsed.formattedElapsed)
                    .font(.title3.monospacedDigit())

                Button {
                    Task {
                        manager.isRunning ? await manager.stop() : await manager.start()
                    }
                } label: {
                    Label(manager.isRunning ? "Stop" : "Start", systemImage: manager.isRunning ? "stop.fill" : "play.fill")
                }
                .buttonStyle(.borderedProminent)
                .tint(manager.isRunning ? .red : .green)
            }
            .padding(.horizontal, 6)
            .task(id: context.date) {
                manager.simulateTick()
            }
        }
    }

    private var statusColor: Color {
        switch manager.status {
        case .below: .orange
        case .inZone: .green
        case .above: .red
        }
    }
}

private extension TimeInterval {
    var formattedElapsed: String {
        let seconds = Int(self)
        return "\(seconds / 60):\(String(format: "%02d", seconds % 60))"
    }
}
