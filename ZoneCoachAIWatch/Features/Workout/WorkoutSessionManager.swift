import Foundation
import Observation
import SwiftUI
import WatchKit

#if canImport(HealthKit)
import HealthKit
#endif

@MainActor
@Observable
final class WorkoutSessionManager {
    var heartRate: Int = 136 {
        didSet { updateStatus() }
    }
    var elapsed: TimeInterval = 0
    var status: ZoneStatus = .inZone
    var isRunning = false

    let zone = HeartRateZone(lowerBound: 128, upperBound: 145)

    #if canImport(HealthKit)
    private let healthStore = HKHealthStore()
    private var session: HKWorkoutSession?
    private var builder: HKLiveWorkoutBuilder?
    #endif

    func start() async {
        isRunning = true
        updateStatus()

        #if canImport(HealthKit)
        guard HKHealthStore.isHealthDataAvailable() else { return }

        let configuration = HKWorkoutConfiguration()
        configuration.activityType = .running
        configuration.locationType = .outdoor

        do {
            let session = try HKWorkoutSession(healthStore: healthStore, configuration: configuration)
            let builder = session.associatedWorkoutBuilder()
            builder.dataSource = HKLiveWorkoutDataSource(healthStore: healthStore, workoutConfiguration: configuration)
            self.session = session
            self.builder = builder
            session.startActivity(with: .now)
            try await builder.beginCollection(at: .now)
        } catch {
            isRunning = false
        }
        #endif
    }

    func stop() async {
        isRunning = false

        #if canImport(HealthKit)
        session?.end()
        do {
            try await builder?.endCollection(at: .now)
            _ = try await builder?.finishWorkout()
        } catch {
            return
        }
        #endif
    }

    func simulateTick() {
        guard isRunning else { return }
        elapsed += 1
        let drift = [-2, -1, 0, 1, 2, 6, -5].randomElement() ?? 0
        heartRate = max(90, min(180, heartRate + drift))
    }

    private func updateStatus() {
        let newStatus = zone.status(for: heartRate)
        if newStatus != status {
            status = newStatus
            playHaptic(for: newStatus)
        } else {
            status = newStatus
        }
    }

    private func playHaptic(for status: ZoneStatus) {
        switch status {
        case .below:
            WKInterfaceDevice.current().play(.directionUp)
        case .inZone:
            WKInterfaceDevice.current().play(.success)
        case .above:
            WKInterfaceDevice.current().play(.directionDown)
        }
    }
}
