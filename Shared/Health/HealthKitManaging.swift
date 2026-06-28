import Foundation

public enum HealthAuthorizationState: Equatable, Sendable {
    case unavailable
    case notDetermined
    case sharingDenied
    case sharingAuthorized
}

public protocol HealthKitManaging: Sendable {
    func authorizationState() async -> HealthAuthorizationState
    func requestAuthorization() async throws -> HealthAuthorizationState
    func loadTrainingSnapshot() async throws -> TrainingSnapshot
}
