import Foundation

#if canImport(HealthKit)
import HealthKit
#endif

public actor HealthKitManager: HealthKitManaging {
    #if canImport(HealthKit)
    private let store = HKHealthStore()
    #endif

    public init() {}

    public func authorizationState() async -> HealthAuthorizationState {
        #if canImport(HealthKit)
        guard HKHealthStore.isHealthDataAvailable() else { return .unavailable }
        guard let heartRateType = HKObjectType.quantityType(forIdentifier: .heartRate) else {
            return .unavailable
        }

        switch store.authorizationStatus(for: heartRateType) {
        case .notDetermined:
            return .notDetermined
        case .sharingDenied:
            return .sharingDenied
        case .sharingAuthorized:
            return .sharingAuthorized
        @unknown default:
            return .notDetermined
        }
        #else
        return .unavailable
        #endif
    }

    public func requestAuthorization() async throws -> HealthAuthorizationState {
        #if canImport(HealthKit)
        guard HKHealthStore.isHealthDataAvailable() else { return .unavailable }

        let readTypes = Set([
            HKObjectType.workoutType(),
            HKObjectType.quantityType(forIdentifier: .heartRate),
            HKObjectType.quantityType(forIdentifier: .restingHeartRate),
            HKObjectType.quantityType(forIdentifier: .heartRateVariabilitySDNN),
            HKObjectType.quantityType(forIdentifier: .vo2Max),
            HKObjectType.quantityType(forIdentifier: .activeEnergyBurned),
            HKObjectType.quantityType(forIdentifier: .bodyMass)
        ].compactMap { $0 })

        let writeTypes: Set<HKSampleType> = [HKObjectType.workoutType()]
        try await store.requestAuthorization(toShare: writeTypes, read: readTypes)
        return await authorizationState()
        #else
        return .unavailable
        #endif
    }

    public func loadTrainingSnapshot() async throws -> TrainingSnapshot {
        // Device-backed metric queries land here. The sample snapshot keeps the UI useful
        // while HealthKit validation is performed on iPhone and Apple Watch hardware.
        TrainingSnapshot.sample
    }
}
