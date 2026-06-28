import Foundation

public struct HeartRateSample: Codable, Equatable, Sendable {
    public let timestamp: Date
    public let beatsPerMinute: Int

    public init(timestamp: Date, beatsPerMinute: Int) {
        self.timestamp = timestamp
        self.beatsPerMinute = beatsPerMinute
    }
}
