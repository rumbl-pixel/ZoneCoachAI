import Foundation

public struct WorkoutHeartRateSeries: Identifiable, Codable, Equatable, Sendable {
    public let id: UUID
    public let startedAt: Date
    public let endedAt: Date
    public let samples: [HeartRateSample]
    public let note: String?

    public init(
        id: UUID = UUID(),
        startedAt: Date,
        endedAt: Date,
        samples: [HeartRateSample],
        note: String? = nil
    ) {
        self.id = id
        self.startedAt = startedAt
        self.endedAt = endedAt
        self.samples = samples.sorted { $0.timestamp < $1.timestamp }
        self.note = note
    }

    public var duration: TimeInterval {
        max(0, endedAt.timeIntervalSince(startedAt))
    }
}
