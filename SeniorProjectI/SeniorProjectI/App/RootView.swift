//
//  RootView.swift
//  SeniorProjectI
//
//  Switches between onboarding and the main app.
//

import SwiftUI

struct RootView: View {
    // TODO: Persist this once accounts exist (Services/). Not saved yet, so onboarding
    // shows on every launch, which is handy while building it.
    @State private var hasCompletedOnboarding = false

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                MainPlaceholderView {
                    hasCompletedOnboarding = false
                }
            } else {
                OnboardingView {
                    hasCompletedOnboarding = true
                }
            }
        }
        .animation(.default, value: hasCompletedOnboarding)
    }
}

/// PLACEHOLDER: replaced by the main tab bar in a later step.
private struct MainPlaceholderView: View {
    let onRestartOnboarding: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Text("Main app")
                .font(Theme.Fonts.title)
                .foregroundStyle(Theme.Colors.brown)
            Button("Restart onboarding") { onRestartOnboarding() }
                .buttonStyle(.link)
        }
    }
}

#Preview {
    RootView()
}
