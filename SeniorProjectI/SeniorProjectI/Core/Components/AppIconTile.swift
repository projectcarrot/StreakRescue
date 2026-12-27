//
//  AppIconTile.swift
//  SeniorProjectI
//

import SwiftUI

/// White rounded tile with the flame logo (Welcome, Connect Apple Health).
struct AppIconTile: View {
    var size: CGFloat = 77

    var body: some View {
        Image(systemName: "flame")
            .font(.system(size: size * 0.31, weight: .semibold))
            .foregroundStyle(Theme.Colors.sangria)
            .frame(width: size * 0.58, height: size * 0.58)
            .background(Theme.Colors.blue, in: .circle)
            .frame(width: size, height: size)
            .background(Theme.Colors.background, in: .rect(cornerRadius: size * 0.23))
            .overlay {
                RoundedRectangle(cornerRadius: size * 0.23)
                    .stroke(Theme.Colors.sangria, lineWidth: 1)
            }
            .shadow(color: Theme.Colors.sangria.opacity(0.12), radius: 10, y: 4)
            .accessibilityHidden(true)
    }
}

#Preview {
    HStack(spacing: 24) {
        AppIconTile()
        AppIconTile(size: 60)
    }
}
