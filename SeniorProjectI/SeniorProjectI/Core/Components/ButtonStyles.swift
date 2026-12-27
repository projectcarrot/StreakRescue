//
//  ButtonStyles.swift
//  SeniorProjectI
//

import SwiftUI

/// Filled sangria button with a soft shadow (e.g. "Get started").
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Theme.Fonts.button)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: Theme.Layout.buttonHeight)
            .background(Theme.Colors.sangria, in: .rect(cornerRadius: Theme.Layout.buttonRadius))
            .shadow(color: Theme.Colors.sangria.opacity(0.25), radius: 12, y: 6)
            .opacity(configuration.isPressed ? 0.85 : 1)
    }
}

/// Sangria text-only button (e.g. "I already have an account").
struct LinkButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Theme.Fonts.link)
            .foregroundStyle(Theme.Colors.sangria)
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

extension ButtonStyle where Self == PrimaryButtonStyle {
    static var primary: PrimaryButtonStyle { PrimaryButtonStyle() }
}

extension ButtonStyle where Self == LinkButtonStyle {
    static var link: LinkButtonStyle { LinkButtonStyle() }
}
