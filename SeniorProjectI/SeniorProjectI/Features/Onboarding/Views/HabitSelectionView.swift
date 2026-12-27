//
//  HabitSelectionView.swift
//  SeniorProjectI
//

import SwiftUI

/// Setup step 2: "Pick your habits".
struct HabitSelectionView: View {
    let viewModel: HabitSelectionViewModel
    let onContinue: () -> Void

    var body: some View {
        SetupStepContainer(
            step: .habits,
            title: "Pick your habits",
            subtitle: Text(viewModel.summary),
            canContinue: viewModel.canContinue,
            onContinue: onContinue
        ) {
            VStack(alignment: .leading, spacing: 20) {
                ForEach(HabitCategory.allCases) { category in
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 8) {
                            Circle()
                                .fill(category.dotColor)
                                .frame(width: 8, height: 8)
                            Text(category.title)
                                .font(Theme.Fonts.sectionHeader)
                                .tracking(0.8)
                                .textCase(.uppercase)
                                .foregroundStyle(Theme.Colors.brown)
                        }
                        .accessibilityElement(children: .combine)
                        .accessibilityAddTraits(.isHeader)

                        // fixedSize + maxHeight keeps all tiles in a row the same height.
                        HStack(spacing: 12) {
                            ForEach(HabitOption.options(in: category)) { habit in
                                HabitTile(habit: habit, isSelected: viewModel.isSelected(habit)) {
                                    viewModel.toggle(habit)
                                }
                            }
                        }
                        .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }
}

/// Selectable habit tile. Selected = sangria border and check badge.
private struct HabitTile: View {
    let habit: HabitOption
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            VStack(spacing: 10) {
                Image(systemName: habit.systemImage)
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Theme.Colors.brown)
                    .frame(width: 44, height: 44)
                    .background(Theme.Colors.background, in: .circle)
                    .accessibilityHidden(true)
                Text(habit.title)
                    .font(Theme.Fonts.cardTitle)
                    .foregroundStyle(Theme.Colors.brown)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, 6)
            .padding(.vertical, 18)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(habit.category.tileFill, in: .rect(cornerRadius: Theme.Layout.cardRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Theme.Layout.cardRadius)
                    .stroke(isSelected ? Theme.Colors.sangria : .clear, lineWidth: 2)
            }
            .overlay(alignment: .topTrailing) {
                CheckBadge(isOn: isSelected)
                    .padding(7)
            }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// Small circle in a tile's corner: sangria with a check when selected, empty white otherwise.
private struct CheckBadge: View {
    let isOn: Bool

    var body: some View {
        Group {
            if isOn {
                Image(systemName: "checkmark")
                    .font(.system(size: 10, weight: .bold))
                    .foregroundStyle(.white)
                    .frame(width: 22, height: 22)
                    .background(Theme.Colors.sangria, in: .circle)
            } else {
                Circle()
                    .fill(Theme.Colors.background)
                    .stroke(Theme.Colors.border, lineWidth: 1)
                    .frame(width: 22, height: 22)
            }
        }
        .accessibilityHidden(true)
    }
}

#Preview("Selected") {
    let viewModel = HabitSelectionViewModel()
    for habit in [HabitOption.sleep, .walking, .studying, .reading] {
        viewModel.toggle(habit)
    }
    return NavigationStack {
        HabitSelectionView(viewModel: viewModel) {}
    }
}

#Preview("Empty") {
    NavigationStack {
        HabitSelectionView(viewModel: HabitSelectionViewModel()) {}
    }
}
