//
//  HealthConnectViewModel.swift
//  SeniorProjectI
//
//  Setup step 4 ("Connect Apple Health").
//

import Foundation

@Observable
final class HealthConnectViewModel {
    var syncSleep = true
    var syncSteps = true
    var syncWorkouts = true

    func finish() {
        // TODO: Request HealthKit read access for the enabled data types via Services/.
    }
}
