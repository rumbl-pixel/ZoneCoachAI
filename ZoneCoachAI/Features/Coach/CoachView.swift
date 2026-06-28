import SwiftUI
import ZoneCoachAIShared

struct CoachView: View {
    @State private var recommendation: CoachingRecommendation?
    @State private var isLoading = false
    private let coach = MockCoachingService()
    private let snapshot = TrainingSnapshot.sample

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text("Coach")
                    .font(.largeTitle.weight(.bold))

                if let recommendation {
                    coachingCard(recommendation)
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity, minHeight: 160)
                }

                Button {
                    Task { await refresh() }
                } label: {
                    Label("Refresh recommendation", systemImage: "arrow.clockwise")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(isLoading)

                Text("ZoneCoachAI offers fitness guidance, not medical advice. Stop training and seek professional help if you feel chest pain, dizziness, or unusual shortness of breath.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding()
        }
        .navigationTitle("Coach")
        .task { await refresh() }
    }

    private func coachingCard(_ recommendation: CoachingRecommendation) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(recommendation.headline)
                .font(.title2.weight(.bold))
            Text(recommendation.summary)
            Divider()
            Label(recommendation.nextWorkout, systemImage: "figure.run")
            Label(recommendation.recoveryNote, systemImage: "moon.zzz")
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    @MainActor
    private func refresh() async {
        isLoading = true
        defer { isLoading = false }
        recommendation = try? await coach.recommendation(for: snapshot)
    }
}
