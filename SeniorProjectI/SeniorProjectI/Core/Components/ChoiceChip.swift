//
//  ChoiceChip.swift
//  SeniorProjectI
//

import SwiftUI

/// Capsule option button. Selected = sangria fill, unselected = white with a light outline.
struct ChoiceChip: View {
    enum Size {
        case regular, small
    }

    let title: LocalizedStringResource
    var size: Size = .regular
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Text(title)
                .font(size == .regular ? Theme.Fonts.chip : Theme.Fonts.chipSmall)
                .foregroundStyle(isSelected ? .white : Theme.Colors.brown)
                .padding(.horizontal, size == .regular ? 14 : 12)
                .padding(.vertical, size == .regular ? 8 : 6)
                .frame(minHeight: size == .regular ? 38 : 30)
                .background(isSelected ? Theme.Colors.sangria : Theme.Colors.background, in: .capsule)
                .overlay {
                    Capsule().stroke(isSelected ? .clear : Theme.Colors.border, lineWidth: 1)
                }
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 16) {
        FlowLayout {
            ChoiceChip(title: "Mornings", isSelected: true) {}
            ChoiceChip(title: "Afternoons", isSelected: false) {}
            ChoiceChip(title: "Evenings", isSelected: false) {}
        }
        FlowLayout {
            ChoiceChip(title: "Morning", size: .small, isSelected: false) {}
            ChoiceChip(title: "Evening", size: .small, isSelected: true) {}
        }
    }
    .padding()
}
