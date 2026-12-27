//
//  ProfileSetupViewModel.swift
//  SeniorProjectI
//
//  Setup step 1 ("About you"). The option enums are UI-side for now and can be
//  mapped to the backend team's Models/ types later.
//

import Foundation

enum AgeRange: CaseIterable, Identifiable {
    case age13to17, age18to24, age25to34, age35Plus

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .age13to17: "13–17"
        case .age18to24: "18–24"
        case .age25to34: "25–34"
        case .age35Plus: "35+"
        }
    }
}

enum ClassSchedule: CaseIterable, Identifiable {
    case mornings, afternoons, evenings, varies

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .mornings: "Mornings"
        case .afternoons: "Afternoons"
        case .evenings: "Evenings"
        case .varies: "Varies"
        }
    }
}

enum Bedtime: CaseIterable, Identifiable {
    case before22, from22to00, after00

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .before22: "Before 22:00"
        case .from22to00: "22:00–00:00"
        case .after00: "After 00:00"
        }
    }
}

enum FocusArea: CaseIterable, Identifiable {
    case sleep, fitness, studyConsistency, reading, language

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .sleep: "Sleep"
        case .fitness: "Fitness"
        case .studyConsistency: "Study consistency"
        case .reading: "Reading"
        case .language: "Language"
        }
    }
}

@Observable
final class ProfileSetupViewModel {
    var ageRange: AgeRange?
    var classSchedule: ClassSchedule?
    var bedtime: Bedtime?
    private(set) var focusAreas: Set<FocusArea> = []

    var canContinue: Bool {
        ageRange != nil && classSchedule != nil && bedtime != nil && !focusAreas.isEmpty
    }

    func isSelected(_ area: FocusArea) -> Bool {
        focusAreas.contains(area)
    }

    func toggle(_ area: FocusArea) {
        if focusAreas.contains(area) {
            focusAreas.remove(area)
        } else {
            focusAreas.insert(area)
        }
    }
}
