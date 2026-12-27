//
//  GoalSetupView.swift
//  SeniorProjectI
//

import SwiftUI

/// Setup step 3: "Set your goals". One card per habit picked in step 2.
struct GoalSetupView: View {
    let viewModel: GoalSetupViewModel
    let onContinue: () -> Void

    var body: some View {
        SetupStepContainer(step: .goals, title: "Set your goals", onContinue: onContinue) {
            VStack(spacing: 12) {
                ForEach(viewModel.habits) { habit in
                    GoalCard(habit: habit, viewModel: viewModel)
                }
            }
        }
    }
}

/// Goal for one habit: header, − / value / + bar, and a time preference.
private struct GoalCard: View {
    let habit: HabitOption
    let viewModel: GoalSetupViewModel

    private var goal: HabitGoal { viewModel.goal(for: habit) }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Image(systemName: habit.systemImage)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Theme.Colors.brown)
                    .frame(width: 34, height: 34)
                    .background(habit.category.iconFill, in: .circle)
                    .accessibilityHidden(true)
                Text(habit.title)
                    .font(Theme.Fonts.cardTitle)
                    .foregroundStyle(Theme.Colors.brown)
                    .accessibilityAddTraits(.isHeader)
                Spacer()
                Text("Your goal")
                    .font(Theme.Fonts.tag)
                    .tracking(0.6)
                    .textCase(.uppercase)
                    .foregroundStyle(Theme.Colors.sangria)
                    .accessibilityHidden(true)
            }

            goalStepper

            HStack(spacing: 8) {
                Image(systemName: "clock")
                    .font(.system(size: 13))
                    .foregroundStyle(Theme.Colors.brownSecondary)
                    .accessibilityHidden(true)
                FlowLayout(spacing: 6, lineSpacing: 6) {
                    if habit == .sleep {
                        ForEach(viewModel.bedtimeOptions) { option in
                            ChoiceChip(
                                title: "\(option.title)",
                                size: .small,
                                isSelected: goal.bedtime == option
                            ) {
                                viewModel.setBedtime(option)
                            }
                            .accessibilityLabel("Bedtime \(option.title)")
                        }
                    } else {
                        ForEach(TimeOfDay.allCases) { time in
                            ChoiceChip(title: time.title, size: .small, isSelected: goal.timeOfDay == time) {
                                viewModel.setTimeOfDay(time, for: habit)
                            }
                        }
                    }
                }
            }
        }
        .padding(16)
        .background(Theme.Colors.background, in: .rect(cornerRadius: Theme.Layout.cardRadius))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.Layout.cardRadius)
                .stroke(Theme.Colors.border, lineWidth: 1)
        }
    }

    private var goalStepper: some View {
        HStack {
            Button {
                withAnimation(.snappy) { viewModel.decrease(habit) }
            } label: {
                Image(systemName: "minus")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Theme.Colors.sangria)
                    .frame(width: 40, height: 40)
                    .background(Theme.Colors.background, in: .circle)
                    .overlay { Circle().stroke(Theme.Colors.sangria, lineWidth: 1.5) }
            }
            .disabled(!viewModel.canDecrease(habit))
            .opacity(viewModel.canDecrease(habit) ? 1 : 0.4)

            Spacer()

            Text(habit.formattedGoal(goal.target))
                .font(Theme.Fonts.goalValue)
                .foregroundStyle(Theme.Colors.brown)
                .contentTransition(.numericText(value: goal.target))

            Spacer()

            Button {
                withAnimation(.snappy) { viewModel.increase(habit) }
            } label: {
                Image(systemName: "plus")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 40, height: 40)
                    .background(Theme.Colors.sangria, in: .circle)
            }
            .disabled(!viewModel.canIncrease(habit))
            .opacity(viewModel.canIncrease(habit) ? 1 : 0.4)
        }
        .padding(8)
        .background(habit.category.tileFill, in: .rect(cornerRadius: 14))
        // VoiceOver: one adjustable element (swipe up / down) instead of two buttons.
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(String(localized: habit.title)) goal")
        .accessibilityValue(habit.formattedGoal(goal.target))
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: viewModel.increase(habit)
            case .decrement: viewModel.decrease(habit)
            @unknown default: break
            }
        }
    }
}

#Preview {
    let viewModel = GoalSetupViewModel()
    viewModel.configure(habits: [.sleep, .walking, .studying, .reading], bedtime: .from22to00)
    return NavigationStack {
        GoalSetupView(viewModel: viewModel) {}
    }
}
