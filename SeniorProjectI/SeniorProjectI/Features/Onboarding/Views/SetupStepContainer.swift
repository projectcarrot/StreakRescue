//
//  SetupStepContainer.swift
//  SeniorProjectI
//

import SwiftUI

/// The four setup steps shown in the step indicator.
enum SetupStep: Int, CaseIterable, Identifiable {
    case profile = 1, habits, goals, health

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .profile: "Profile"
        case .habits: "Habits"
        case .goals: "Goals"
        case .health: "Health"
        }
    }
}

/// Shared layout for setup steps: step indicator, title, subtitle, content,
/// then a back button and Continue.
struct SetupStepContainer<Content: View>: View {
    let step: SetupStep
    let title: LocalizedStringKey
    var subtitle: Text?
    var continueTitle: LocalizedStringKey = "Continue"
    var canContinue = true
    let onContinue: () -> Void
    @ViewBuilder let content: Content

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                SetupStepIndicator(current: step)
                    .padding(.bottom, 28)

                Text(title)
                    .font(Theme.Fonts.title)
                    .tracking(-0.5)
                    .foregroundStyle(Theme.Colors.brown)
                    .padding(.bottom, subtitle == nil ? 20 : 6)

                if let subtitle {
                    subtitle
                        .font(Theme.Fonts.input)
                        .foregroundStyle(Theme.Colors.brownSecondary)
                        .padding(.bottom, 20)
                }

                content

                HStack(spacing: 12) {
                    Button { dismiss() } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Theme.Colors.brown)
                            .frame(width: Theme.Layout.buttonHeight, height: Theme.Layout.buttonHeight)
                            .background(Theme.Colors.background, in: .rect(cornerRadius: Theme.Layout.buttonRadius))
                            .overlay {
                                RoundedRectangle(cornerRadius: Theme.Layout.buttonRadius)
                                    .stroke(Theme.Colors.border, lineWidth: 1)
                            }
                    }
                    .accessibilityLabel("Back")

                    Button(continueTitle) { onContinue() }
                        .buttonStyle(.primary)
                        .disabled(!canContinue)
                }
                .padding(.top, 28)
            }
            .padding(.horizontal, Theme.Layout.setupPadding)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .background(Theme.Colors.background)
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

/// Numbered circles connected by lines. Done = blue with a check, current = sangria.
struct SetupStepIndicator: View {
    let current: SetupStep

    private let circleSize: CGFloat = 30

    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            ForEach(SetupStep.allCases) { step in
                VStack(spacing: 6) {
                    circle(for: step)
                    Text(step.title)
                        .font(Theme.Fonts.stepLabel)
                        .foregroundStyle(labelColor(for: step))
                        .lineLimit(1)
                        .fixedSize()
                }
                .frame(width: 56)

                if step != SetupStep.allCases.last {
                    Rectangle()
                        .fill(step.rawValue < current.rawValue ? Theme.Colors.blue : Theme.Colors.border)
                        .frame(height: 1.5)
                        .padding(.top, circleSize / 2)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Step \(current.rawValue) of \(SetupStep.allCases.count), \(String(localized: current.title))")
    }

    @ViewBuilder
    private func circle(for step: SetupStep) -> some View {
        if step.rawValue < current.rawValue {
            Image(systemName: "checkmark")
                .font(.system(size: 12, weight: .bold))
                .foregroundStyle(Theme.Colors.brown)
                .frame(width: circleSize, height: circleSize)
                .background(Theme.Colors.blue, in: .circle)
        } else if step == current {
            Text(step.rawValue, format: .number)
                .font(Theme.Fonts.label)
                .foregroundStyle(.white)
                .frame(width: circleSize, height: circleSize)
                .background(Theme.Colors.sangria, in: .circle)
        } else {
            Text(step.rawValue, format: .number)
                .font(Theme.Fonts.label)
                .foregroundStyle(Theme.Colors.brownSecondary)
                .frame(width: circleSize, height: circleSize)
                .background(Theme.Colors.background, in: .circle)
                .overlay { Circle().stroke(Theme.Colors.border, lineWidth: 1) }
        }
    }

    private func labelColor(for step: SetupStep) -> Color {
        if step == current { return Theme.Colors.sangria }
        if step.rawValue < current.rawValue { return Theme.Colors.brown }
        return Theme.Colors.brownSecondary
    }
}

#Preview {
    VStack(spacing: 32) {
        SetupStepIndicator(current: .profile)
        SetupStepIndicator(current: .habits)
    }
    .padding()
}
