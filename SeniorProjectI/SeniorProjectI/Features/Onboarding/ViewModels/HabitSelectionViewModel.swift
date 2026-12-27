//
//  HabitSelectionViewModel.swift
//  SeniorProjectI
//
//  Setup step 2 ("Pick your habits"). HabitOption is UI-side for now and can be
//  mapped to the backend team's Models/ types later.
//

import SwiftUI

enum HabitCategory: CaseIterable, Identifiable {
    case health, academic

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .health: "Health"
        case .academic: "Academic"
        }
    }

    /// Dot next to the section header.
    var dotColor: Color {
        switch self {
        case .health: Theme.Colors.blue
        case .academic: Theme.Colors.sangria
        }
    }

    /// Circle behind a habit's icon on goal cards.
    var iconFill: Color {
        switch self {
        case .health: Theme.Colors.blue.opacity(0.6)
        case .academic: Theme.Colors.pink.opacity(0.7)
        }
    }

    /// Background of the habit tiles in this category.
    var tileFill: Color {
        switch self {
        case .health: Theme.Colors.blue.opacity(0.15)
        case .academic: Theme.Colors.pink.opacity(0.2)
        }
    }
}

enum HabitOption: CaseIterable, Identifiable {
    case sleep, walking, exercise
    case studying, reading, newLanguage

    var id: Self { self }

    var category: HabitCategory {
        switch self {
        case .sleep, .walking, .exercise: .health
        case .studying, .reading, .newLanguage: .academic
        }
    }

    var title: LocalizedStringResource {
        switch self {
        case .sleep: "Sleep"
        case .walking: "Walking"
        case .exercise: "Exercise"
        case .studying: "Studying"
        case .reading: "Reading"
        case .newLanguage: "New language"
        }
    }

    var systemImage: String {
        switch self {
        case .sleep: "moon"
        case .walking: "shoeprints.fill"
        case .exercise: "dumbbell"
        case .studying: "graduationcap"
        case .reading: "book"
        case .newLanguage: "globe"
        }
    }

    static func options(in category: HabitCategory) -> [HabitOption] {
        allCases.filter { $0.category == category }
    }
}

@Observable
final class HabitSelectionViewModel {
    private(set) var selected: Set<HabitOption> = []

    var canContinue: Bool { !selected.isEmpty }

    func isSelected(_ habit: HabitOption) -> Bool {
        selected.contains(habit)
    }

    func toggle(_ habit: HabitOption) {
        if selected.contains(habit) {
            selected.remove(habit)
        } else {
            selected.insert(habit)
        }
    }

    /// Subtitle, e.g. "4 selected · health and academic".
    var summary: String {
        let count = selected.count
        let hasHealth = selected.contains { $0.category == .health }
        let hasAcademic = selected.contains { $0.category == .academic }

        switch (hasHealth, hasAcademic) {
        case (true, true): return String(localized: "\(count) selected · health and academic")
        case (true, false): return String(localized: "\(count) selected · health")
        case (false, true): return String(localized: "\(count) selected · academic")
        case (false, false): return String(localized: "Choose at least one habit")
        }
    }
}
