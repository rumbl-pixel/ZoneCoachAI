import Foundation

public enum ZoneStatus: String, Codable, CaseIterable, Sendable {
    case below
    case inZone
    case above

    public var coachingLabel: String {
        switch self {
        case .below: "Ease up into Zone 2"
        case .inZone: "Hold steady"
        case .above: "Back off gently"
        }
    }
}

public struct HeartRateZone: Codable, Equatable, Sendable {
    public let lowerBound: Int
    public let upperBound: Int

    public init(lowerBound: Int, upperBound: Int) {
        self.lowerBound = lowerBound
        self.upperBound = upperBound
    }

    public func status(for heartRate: Int) -> ZoneStatus {
        if heartRate < lowerBound { return .below }
        if heartRate > upperBound { return .above }
        return .inZone
    }
}
