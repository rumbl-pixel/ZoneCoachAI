import Foundation

public struct WorkoutSummary: Identifiable, Codable, Equatable, Sendable {
    public let id: UUID
    public let startedAt: Date
    public let duration: TimeInterval
    public let averageHeartRate: Int
    public let zone2Minutes: Int
    public let compliance: Double
    public let note: String?

    public init(
        id: UUID = UUID(),
        startedAt: Date,
        duration: TimeInterval,
        averageHeartRate: Int,
        zone2Minutes: Int,
        compliance: Double,
        note: String? = nil
    ) {
        self.id = id
        self.startedAt = startedAt
        self.duration = duration
        self.averageHeartRate = averageHeartRate
        self.zone2Minutes = zone2Minutes
        self.compliance = compliance
        self.note = note
    }
}

public extension WorkoutSummary {
    static let samples: [WorkoutSummary] = [
        .init(startedAt: .now.addingTimeInterval(-86_400), duration: 2_700, averageHeartRate: 136, zone2Minutes: 38, compliance: 0.84, note: "Felt smooth after the first ten minutes."),
        .init(startedAt: .now.addingTimeInterval(-259_200), duration: 2_100, averageHeartRate: 141, zone2Minutes: 24, compliance: 0.69, note: "A little hot on the hills."),
        .init(startedAt: .now.addingTimeInterval(-518_400), duration: 1_800, averageHeartRate: 132, zone2Minutes: 27, compliance: 0.90, note: "Easy spin, good control.")
    ]
}
