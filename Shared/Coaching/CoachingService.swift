import Foundation

public struct CoachingRecommendation: Codable, Equatable, Sendable {
    public let headline: String
    public let summary: String
    public let nextWorkout: String
    public let recoveryNote: String

    public init(headline: String, summary: String, nextWorkout: String, recoveryNote: String) {
        self.headline = headline
        self.summary = summary
        self.nextWorkout = nextWorkout
        self.recoveryNote = recoveryNote
    }
}

public protocol CoachingService: Sendable {
    func recommendation(for snapshot: TrainingSnapshot) async throws -> CoachingRecommendation
}
