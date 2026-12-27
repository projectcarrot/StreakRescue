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
    @State private var hasCompletedOnboarding = ProcessInfo.processInfo.arguments.contains("-skipOnboarding")

    var body: some View {
        Group {
            if hasCompletedOnboarding {
                MainTabView()
            } else {
                OnboardingView {
                    hasCompletedOnboarding = true
                }
            }
        }
        .animation(.default, value: hasCompletedOnboarding)
    }
}

#Preview {
    RootView()
}
