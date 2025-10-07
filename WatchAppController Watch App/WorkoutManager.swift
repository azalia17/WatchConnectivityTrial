//
//  WorkoutManager.swift
//  WatchAppController Watch App
//
//  Created by Azalia Amanda on 06/10/25.
//

import Foundation
import HealthKit

class WorkoutManager: NSObject, HKWorkoutSessionDelegate {
    private let healthStore = HKHealthStore()
    private var workoutSession: HKWorkoutSession?
    private var builder: HKLiveWorkoutBuilder?

    func requestAuthorization(completion: @escaping (Bool) -> Void) {
        let types: Set = [HKObjectType.workoutType()]
        healthStore.requestAuthorization(toShare: types, read: types) { success, error in
            if !success {
                print("❌ HealthKit authorization failed: \(error?.localizedDescription ?? "Unknown error")")
            }
            DispatchQueue.main.async {
                completion(success)
            }
        }
    }


    func startWorkout() {
        let config = HKWorkoutConfiguration()
        config.activityType = .other
        config.locationType = .unknown

        do {
            workoutSession = try HKWorkoutSession(healthStore: healthStore, configuration: config)
            builder = workoutSession?.associatedWorkoutBuilder()

            workoutSession?.delegate = self
            builder?.dataSource = HKLiveWorkoutDataSource(healthStore: healthStore, workoutConfiguration: config)

            workoutSession?.startActivity(with: Date())
            builder?.beginCollection(withStart: Date()) { success, error in
                if !success {
                    print("❌ Failed to begin workout data collection")
                }
            }

            print("🏃‍♂️ Workout session started")
        } catch {
            print("❌ Failed to start workout session: \(error.localizedDescription)")
        }
    }

    func endWorkout() {
        workoutSession?.end()
        builder?.endCollection(withEnd: Date()) { _, _ in
            self.builder?.finishWorkout { _, _ in
                print("🏁 Workout session ended")
            }
        }
    }

    // MARK: - HKWorkoutSessionDelegate

    func workoutSession(_ workoutSession: HKWorkoutSession, didChangeTo toState: HKWorkoutSessionState, from fromState: HKWorkoutSessionState, date: Date) {
        print("📶 Workout session state changed: \(toState.rawValue)")
    }

    func workoutSession(_ workoutSession: HKWorkoutSession, didFailWithError error: Error) {
        print("❌ Workout session failed: \(error.localizedDescription)")
    }
}
