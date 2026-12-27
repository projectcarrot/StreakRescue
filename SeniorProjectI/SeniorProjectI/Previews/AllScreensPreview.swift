//
//  AllScreensPreview.swift
//  SeniorProjectI
//
//  Preview-only file: a visual overview of every screen in flow order.
//  It contains no app logic and is not referenced by any other code.
//  Each screen keeps its own #Preview in its own file; this one just
//  gathers them in one canvas for quick side-by-side review.
//

import SwiftUI

// MARK: - App

#Preview("00 · Root (Live Flow)") {
    RootView()
}

// MARK: - Onboarding

#Preview("01 · Welcome") {
    NavigationStack {
        WelcomeView(onGetStarted: {}, onSignIn: {})
    }
}

// MARK: - Auth

#Preview("02 · Create Account") {
    NavigationStack {
        CreateAccountView(viewModel: CreateAccountViewModel()) {}
    }
}

#Preview("03 · Sign In") {
    NavigationStack {
        SignInView(viewModel: SignInViewModel()) {}
    }
}

// MARK: - Setup Steps

#Preview("04 · Profile Setup") {
    let viewModel = ProfileSetupViewModel()
    viewModel.ageRange = .age18to24
    viewModel.classSchedule = .mornings
    viewModel.bedtime = .from22to00
    viewModel.toggle(.sleep)
    viewModel.toggle(.studyConsistency)
    return NavigationStack {
        ProfileSetupView(viewModel: viewModel) {}
    }
}

#Preview("05 · Habit Selection") {
    let viewModel = HabitSelectionViewModel()
    for habit in [HabitOption.sleep, .walking, .studying, .reading] {
        viewModel.toggle(habit)
    }
    return NavigationStack {
        HabitSelectionView(viewModel: viewModel) {}
    }
}

#Preview("06 · Goal Setup") {
    let viewModel = GoalSetupViewModel()
    viewModel.configure(habits: [.sleep, .walking, .studying, .reading], bedtime: .from22to00)
    return NavigationStack {
        GoalSetupView(viewModel: viewModel) {}
    }
}

#Preview("07 · Health Connect") {
    NavigationStack {
        HealthConnectView(viewModel: HealthConnectViewModel()) {}
    }
}

// MARK: - Full Onboarding Flow

#Preview("08 · Onboarding (Interactive)") {
    OnboardingView {}
}

// MARK: - Main App

#Preview("09 · Main Tabs") {
    MainTabView()
}

#Preview("10 · Today") {
    NavigationStack {
        TodayView()
    }
}

#Preview("11 · Track") {
    NavigationStack {
        TrackView()
    }
}

#Preview("12 · Session Feedback") {
    SessionFeedbackView()
}

#Preview("13 · Health") {
    NavigationStack {
        HealthView()
    }
}

#Preview("14 · Weekly Summary") {
    NavigationStack {
        WeeklySummaryView()
    }
}

#Preview("15 · Profile") {
    NavigationStack {
        ProfileView()
    }
}

// MARK: - Analysis

#Preview("16 · Monthly Overview") {
    NavigationStack {
        MonthlyOverviewView()
    }
}

#Preview("17 · Your Plan") {
    NavigationStack {
        PlanView()
    }
}
