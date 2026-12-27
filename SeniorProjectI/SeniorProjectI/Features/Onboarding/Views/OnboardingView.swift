//
//  OnboardingView.swift
//  SeniorProjectI
//

import SwiftUI

/// Navigation container for onboarding. Welcome is the root screen.
struct OnboardingView: View {
    /// Called when the user taps "Finish setup" on the last step.
    let onFinish: () -> Void
    @State private var viewModel = OnboardingViewModel()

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
            CreateAccountView(viewModel: viewModel.createAccount) { viewModel.show(.profileSetup) }
        case .signIn:
            SignInView(viewModel: viewModel.signIn) { onFinish() }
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
