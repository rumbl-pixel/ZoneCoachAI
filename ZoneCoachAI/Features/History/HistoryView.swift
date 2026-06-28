import SwiftUI
import ZoneCoachAIShared

struct HistoryView: View {
    private let workouts = WorkoutSummary.samples

    var body: some View {
        List(workouts) { workout in
            VStack(alignment: .leading, spacing: 6) {
                Text(workout.startedAt, style: .date)
                    .font(.headline)
                Text("\(Int(workout.duration / 60)) minutes - \(workout.zone2Minutes) Zone 2 minutes")
                    .foregroundStyle(.secondary)
                if let note = workout.note {
                    Text(note)
                        .font(.footnote)
                }
            }
            .padding(.vertical, 4)
        }
        .navigationTitle("History")
    }
}
