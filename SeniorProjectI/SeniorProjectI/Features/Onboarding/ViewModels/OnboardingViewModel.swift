//
//  OnboardingViewModel.swift
//  SeniorProjectI
//

import Foundation

/// Screens pushed from Welcome.
enum OnboardingRoute: Hashable {
    case createAccount
    case signIn
    case profileSetup
    case habitSelection
    case goalSetup
    case healthConnect
}

/// Owns onboarding navigation and the setup steps' view models, so answers are kept
/// when the user goes back and forth between steps.
@Observable
final class OnboardingViewModel {
    var path: [OnboardingRoute] = []
    let createAccount = CreateAccountViewModel()
    let signIn = SignInViewModel()
    let profile = ProfileSetupViewModel()
    let habits = HabitSelectionViewModel()
    let goals = GoalSetupViewModel()
    let health = HealthConnectViewModel()

    func show(_ route: OnboardingRoute) {
        path.append(route)
    }

    /// Builds goal cards from the habits (step 2) and bedtime (step 1), then shows step 3.
    func showGoals() {
        goals.configure(habits: habits.selected, bedtime: profile.bedtime)
        show(.goalSetup)
    }
}
