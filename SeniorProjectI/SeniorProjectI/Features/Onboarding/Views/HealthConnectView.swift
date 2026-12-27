//
//  HealthConnectView.swift
//  SeniorProjectI
//

import SwiftUI

/// Setup step 4: "Connect Apple Health".
struct HealthConnectView: View {
    @Bindable var viewModel: HealthConnectViewModel
    let onFinish: () -> Void

    var body: some View {
        SetupStepContainer(
            step: .health,
            title: "Connect Apple Health",
//            subtitle: Text("Sleep, steps and workouts sync on their own."),
            continueTitle: "Finish setup",
            onContinue: {
                viewModel.finish()
                onFinish()
            }
        ) {
            VStack(spacing: 16) {
                // Apple Health → StreakRescue
                HStack(spacing: 16) {
                    Image(systemName: "heart.fill")
                        .font(.system(size: 26))
                        .foregroundStyle(Theme.Colors.sangria)
                        .frame(width: 60, height: 60)
                        .background(Theme.Colors.background, in: .rect(cornerRadius: 14))
                        .shadow(color: Theme.Colors.brown.opacity(0.1), radius: 10, y: 4)
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .medium))
                        .foregroundStyle(Theme.Colors.blue)
                    AppIconTile(size: 60)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 4)
                .accessibilityHidden(true)

                VStack(spacing: 0) {
                    HealthSyncRow(title: "Sleep", subtitle: "Time asleep", systemImage: "moon", isOn: $viewModel.syncSleep)
                    Divider().overlay(Theme.Colors.border)
                    HealthSyncRow(title: "Walking", subtitle: "Daily step count", systemImage: "shoeprints.fill", isOn: $viewModel.syncSteps)
                    Divider().overlay(Theme.Colors.border)
                    HealthSyncRow(title: "Exercises", subtitle: "Type and duration", systemImage: "dumbbell.fill", isOn: $viewModel.syncWorkouts)
                }
                .background(Theme.Colors.background, in: .rect(cornerRadius: Theme.Layout.cardRadius))
                .overlay {
                    RoundedRectangle(cornerRadius: Theme.Layout.cardRadius)
                        .stroke(Theme.Colors.border, lineWidth: 1)
                }

                HStack(alignment: .top, spacing: 10) {
                    Image(systemName: "info.circle")
                        .font(.system(size: 15))
                        .foregroundStyle(Theme.Colors.sangria)
                        .accessibilityHidden(true)
                    Text("Study, reading and language use built-in timers. Sleep and workouts can always be added manually.")
                        .font(Theme.Fonts.caption)
                        .foregroundStyle(Theme.Colors.brown)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Theme.Colors.blue.opacity(0.15), in: .rect(cornerRadius: Theme.Layout.cardRadius))
            }
        }
    }
}

/// One data type with an on/off switch.
private struct HealthSyncRow: View {
    let title: LocalizedStringKey
    let subtitle: LocalizedStringKey
    let systemImage: String
    @Binding var isOn: Bool

    var body: some View {
        Toggle(isOn: $isOn) {
            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(Theme.Colors.brown)
                    .frame(width: 36, height: 36)
                    .background(Theme.Colors.blue.opacity(0.15), in: .rect(cornerRadius: 10))
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(Theme.Fonts.cardTitle)
                        .foregroundStyle(Theme.Colors.brown)
                    Text(subtitle)
                        .font(Theme.Fonts.caption)
                        .foregroundStyle(Theme.Colors.brownSecondary)
                }
            }
        }
        .tint(Theme.Colors.sangria)
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
    }
}

#Preview {
    NavigationStack {
        HealthConnectView(viewModel: HealthConnectViewModel()) {}
    }
}
