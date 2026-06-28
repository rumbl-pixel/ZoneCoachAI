import SwiftUI
import ZoneCoachAIShared

struct DashboardView: View {
    private let snapshot = TrainingSnapshot.sample

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                header
                zoneCard
                progressGrid
                recentWorkouts
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("ZoneCoachAI")
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("AI trainer")
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)
            Text("Build your aerobic base without chasing intensity.")
                .font(.title2.weight(.bold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var zoneCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Label("Target Zone 2", systemImage: "heart.fill")
                .font(.headline)
            Text("\(snapshot.zone.lowerBound)-\(snapshot.zone.upperBound)")
                .font(.system(size: 58, weight: .bold, design: .rounded))
                .monospacedDigit()
            Text("beats per minute")
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private var progressGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            MetricCard(title: "This week", value: "\(snapshot.weeklyZone2Minutes)m", detail: "of \(snapshot.weeklyTargetMinutes)m")
            MetricCard(title: "Control", value: "\(Int(snapshot.averageCompliance * 100))%", detail: "in target")
            MetricCard(title: "Resting HR", value: snapshot.restingHeartRate.map { "\($0)" } ?? "--", detail: "bpm")
            MetricCard(title: "VO2 max", value: snapshot.vo2Max.map { String(format: "%.1f", $0) } ?? "--", detail: "estimate")
        }
    }

    private var recentWorkouts: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Recent workouts")
                .font(.headline)
            ForEach(snapshot.recentWorkouts) { workout in
                WorkoutRow(workout: workout)
            }
        }
    }
}

private struct MetricCard: View {
    let title: String
    let value: String
    let detail: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(value)
                .font(.title.weight(.bold))
                .monospacedDigit()
            Text(detail)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

private struct WorkoutRow: View {
    let workout: WorkoutSummary

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "figure.run.circle.fill")
                .font(.title2)
                .foregroundStyle(.green)
            VStack(alignment: .leading, spacing: 4) {
                Text(workout.startedAt, style: .date)
                    .font(.headline)
                Text("\(workout.zone2Minutes)m Zone 2 - \(Int(workout.compliance * 100))% control")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
        .padding()
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
