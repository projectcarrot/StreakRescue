//
//  OnboardingView.swift
//  SeniorProjectI
//

import SwiftUI

/// Navigation container for onboarding. Welcome is the root screen.
struct OnboardingView: View {
    @State private var viewModel = OnboardingViewModel()

    /// Called when the user taps "Finish setup" on the last step.
    let onFinish: () -> Void

    var body: some View {
        NavigationStack(path: $viewModel.path) {
            WelcomeView(
                onGetStarted: { viewModel.show(.createAccount) },
                onSignIn: { viewModel.show(.signIn) }
            )
            .navigationDestination(for: OnboardingRoute.self) { route in
                destination(for: route)
            }
        }
    }

    @ViewBuilder
    private func destination(for route: OnboardingRoute) -> some View {
        switch route {
        case .createAccount:
            CreateAccountView { viewModel.show(.profileSetup) }
        case .signIn:
            SignInView()
        case .profileSetup:
            ProfileSetupView(viewModel: viewModel.profile) { viewModel.show(.habitSelection) }
        case .habitSelection:
            HabitSelectionView(viewModel: viewModel.habits) { viewModel.showGoals() }
        case .goalSetup:
            GoalSetupView(viewModel: viewModel.goals) { viewModel.show(.healthConnect) }
        case .healthConnect:
            HealthConnectView(viewModel: viewModel.health) { onFinish() }
        }
    }
}

#Preview {
    OnboardingView {}
}
