//
//  ProfileSetupView.swift
//  SeniorProjectI
//

import SwiftUI

/// Setup step 1: "About you".
struct ProfileSetupView: View {
    let viewModel: ProfileSetupViewModel
    let onContinue: () -> Void

    var body: some View {
        SetupStepContainer(
            step: .profile,
            title: "About you",
            subtitle: Text("Four quick questions to tailor your goals."),
            canContinue: viewModel.canContinue,
            onContinue: onContinue
        ) {
            VStack(spacing: 12) {
                QuestionCard(title: "Age", systemImage: "birthday.cake", hint: "Sets guidelines") {
                    ForEach(AgeRange.allCases) { age in
                        ChoiceChip(title: age.title, isSelected: viewModel.ageRange == age) {
                            viewModel.ageRange = age
                        }
                    }
                }

                QuestionCard(title: "Class schedule", systemImage: "calendar", hint: "Mostly") {
                    ForEach(ClassSchedule.allCases) { schedule in
                        ChoiceChip(title: schedule.title, isSelected: viewModel.classSchedule == schedule) {
                            viewModel.classSchedule = schedule
                        }
                    }
                }

                QuestionCard(title: "Usual bedtime", systemImage: "moon") {
                    ForEach(Bedtime.allCases) { bedtime in
                        ChoiceChip(title: bedtime.title, isSelected: viewModel.bedtime == bedtime) {
                            viewModel.bedtime = bedtime
                        }
                    }
                }

                QuestionCard(title: "Focus areas", systemImage: "target", hint: "Pick any") {
                    ForEach(FocusArea.allCases) { area in
                        ChoiceChip(title: area.title, isSelected: viewModel.isSelected(area)) {
                            viewModel.toggle(area)
                        }
                    }
                }
            }
        }
    }
}

/// Outlined card with an icon, a title, an optional hint, and wrapping chips.
private struct QuestionCard<Chips: View>: View {
    let title: LocalizedStringKey
    let systemImage: String
    var hint: LocalizedStringKey?
    @ViewBuilder let chips: Chips

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: systemImage)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.Colors.sangria)
                    .frame(width: 20)
                    .accessibilityHidden(true)
                Text(title)
                    .font(Theme.Fonts.cardTitle)
                    .foregroundStyle(Theme.Colors.brown)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                if let hint {
                    Text(hint)
                        .font(Theme.Fonts.caption)
                        .foregroundStyle(Theme.Colors.brownSecondary)
                }
            }

            FlowLayout {
                chips
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay {
            RoundedRectangle(cornerRadius: Theme.Layout.cardRadius)
                .stroke(Theme.Colors.brown, lineWidth: 1)
        }
    }
}

#Preview("Filled in") {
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

#Preview("Empty") {
    NavigationStack {
        ProfileSetupView(viewModel: ProfileSetupViewModel()) {}
    }
}
