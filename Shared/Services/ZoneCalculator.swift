import Foundation

public struct ZoneCalculator: Sendable {
    public init() {}

    public func zone2Range(age: Int?, restingHeartRate: Int?, measuredMaxHeartRate: Int?) -> HeartRateZone {
        let maxHeartRate = measuredMaxHeartRate ?? estimatedMaxHeartRate(age: age)

        if let restingHeartRate {
            let reserve = maxHeartRate - restingHeartRate
            let lower = restingHeartRate + Int((Double(reserve) * 0.60).rounded())
            let upper = restingHeartRate + Int((Double(reserve) * 0.70).rounded())
            return HeartRateZone(lowerBound: lower, upperBound: upper)
        }

        return HeartRateZone(
            lowerBound: Int((Double(maxHeartRate) * 0.60).rounded()),
            upperBound: Int((Double(maxHeartRate) * 0.70).rounded())
        )
    }

    public func estimatedMaxHeartRate(age: Int?) -> Int {
        guard let age else { return 185 }
        return max(150, 220 - age)
    }
}
