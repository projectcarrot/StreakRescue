//
//  GoalSetupViewModel.swift
//  SeniorProjectI
//
//  Setup step 3 ("Set your goals"): one goal per habit picked in step 2.
//

import Foundation

enum TimeOfDay: CaseIterable, Identifiable {
    case morning, afternoon, evening

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .morning: "Morning"
        case .afternoon: "Afternoon"
        case .evening: "Evening"
        }
    }
}

/// Target bedtime for the sleep goal, e.g. 23:00.
struct BedtimeTarget: Hashable, Identifiable {
    let hour: Int
    let minute: Int

    var id: Self { self }

    /// 24-hour label, matching the step 1 bedtime options.
    var title: String {
        String(format: "%02d:%02d", hour, minute)
    }

    /// Three choices around the bedtime answered in step 1. The middle one is the default.
    static func options(for bedtime: Bedtime?) -> [BedtimeTarget] {
        switch bedtime {
        case .before22:
            [BedtimeTarget(hour: 21, minute: 30), BedtimeTarget(hour: 22, minute: 0), BedtimeTarget(hour: 22, minute: 30)]
        case .after00:
            [BedtimeTarget(hour: 0, minute: 0), BedtimeTarget(hour: 0, minute: 30), BedtimeTarget(hour: 1, minute: 0)]
        case .from22to00, nil:
            [BedtimeTarget(hour: 22, minute: 30), BedtimeTarget(hour: 23, minute: 0), BedtimeTarget(hour: 23, minute: 30)]
        }
    }
}

/// The user's goal for one habit.
struct HabitGoal {
    var target: Double
    /// Preferred time of day (all habits except sleep).
    var timeOfDay: TimeOfDay
    /// Target bedtime (sleep only).
    var bedtime: BedtimeTarget?
}

// MARK: - Goal rules per habit

extension HabitOption {
    var defaultGoal: Double {
        switch self {
        case .sleep: 8
        case .walking: 8000
        case .exercise: 30
        case .studying: 120
        case .reading: 30
        case .newLanguage: 20
        }
    }

    /// How much one tap on − / + changes the goal.
    var goalStep: Double {
        switch self {
        case .sleep: 0.5
        case .walking: 500
        case .exercise, .reading, .newLanguage: 5
        case .studying: 15
        }
    }

    var goalRange: ClosedRange<Double> {
        switch self {
        case .sleep: 5...10
        case .walking: 1000...20000
        case .exercise: 10...120
        case .studying: 15...480
        case .reading: 5...180
        case .newLanguage: 5...120
        }
    }

    /// Display text, e.g. "8 h", "8,000 steps", "120 min".
    func formattedGoal(_ value: Double) -> String {
        switch self {
        case .sleep:
            String(localized: "\(value.formatted(.number.precision(.fractionLength(0...1)))) h")
        case .walking:
            String(localized: "\(Int(value).formatted()) steps")
        case .exercise, .studying, .reading, .newLanguage:
            String(localized: "\(Int(value)) min")
        }
    }
}

// MARK: - View model

@Observable
final class GoalSetupViewModel {
    private(set) var habits: [HabitOption] = []
    private(set) var bedtimeOptions = BedtimeTarget.options(for: nil)
    /// Goals are kept for deselected habits too, so re-selecting one restores its edits.
    private var goals: [HabitOption: HabitGoal] = [:]

    /// Syncs with the habits from step 2 and the bedtime from step 1.
    func configure(habits selected: Set<HabitOption>, bedtime: Bedtime?) {
        habits = HabitOption.allCases.filter { selected.contains($0) }

        let newOptions = BedtimeTarget.options(for: bedtime)
        if newOptions != bedtimeOptions {
            bedtimeOptions = newOptions
            goals[.sleep]?.bedtime = newOptions[1]
        }

        for habit in habits where goals[habit] == nil {
            goals[habit] = HabitGoal(
                target: habit.defaultGoal,
                timeOfDay: .evening,
                bedtime: habit == .sleep ? bedtimeOptions[1] : nil
            )
        }
    }

    func goal(for habit: HabitOption) -> HabitGoal {
        goals[habit] ?? HabitGoal(target: habit.defaultGoal, timeOfDay: .evening)
    }

    func canDecrease(_ habit: HabitOption) -> Bool {
        goal(for: habit).target > habit.goalRange.lowerBound
    }

    func canIncrease(_ habit: HabitOption) -> Bool {
        goal(for: habit).target < habit.goalRange.upperBound
    }

    func decrease(_ habit: HabitOption) {
        setTarget(goal(for: habit).target - habit.goalStep, for: habit)
    }

    func increase(_ habit: HabitOption) {
        setTarget(goal(for: habit).target + habit.goalStep, for: habit)
    }

    func setTimeOfDay(_ time: TimeOfDay, for habit: HabitOption) {
        goals[habit, default: goal(for: habit)].timeOfDay = time
    }

    func setBedtime(_ bedtime: BedtimeTarget) {
        goals[.sleep, default: goal(for: .sleep)].bedtime = bedtime
    }

    private func setTarget(_ value: Double, for habit: HabitOption) {
        let clamped = min(max(value, habit.goalRange.lowerBound), habit.goalRange.upperBound)
        goals[habit, default: goal(for: habit)].target = clamped
    }
}
