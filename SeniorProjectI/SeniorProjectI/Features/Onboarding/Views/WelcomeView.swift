//
//  WelcomeView.swift
//  SeniorProjectI
//

import SwiftUI

struct WelcomeView: View {
    let onGetStarted: () -> Void
    let onSignIn: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    AppIconTile()
                        .padding(.bottom, 28)

                    Text("StreakRescue")
                        .font(Theme.Fonts.display)
                        .tracking(-1)
                        .foregroundStyle(Theme.Colors.brown)
                        .padding(.bottom, 8)

                    Text("Understand your habits.\nPlan a better month.")
                        .font(Theme.Fonts.body)
                        .lineSpacing(4)
                        .foregroundStyle(Theme.Colors.brownSecondary)
                        .padding(.bottom, 32)

                    HStack(spacing: 12) {
                        FeatureTile(
                            title: "Track",
                            systemImage: "waveform.path.ecg",
                            fill: Theme.Colors.blue.opacity(0.15),
                            border: Theme.Colors.blue.opacity(0.6)
                        )
                        FeatureTile(
                            title: "Analyze",
                            systemImage: "link",
                            fill: Theme.Colors.pink.opacity(0.18),
                            border: Theme.Colors.pink.opacity(0.8)
                        )
                        FeatureTile(
                            title: "Plan",
                            systemImage: "target",
                            fill: Theme.Colors.background,
                            border: Theme.Colors.sangria
                        )
                    }
                }
                .padding(.horizontal, Theme.Layout.screenPadding)
                .padding(.top, 24)
            }
            .scrollBounceBehavior(.basedOnSize)

            VStack(spacing: 24) {
                Button("Get started") { onGetStarted() }
                    .buttonStyle(.primary)
                Button("I already have an account") { onSignIn() }
                    .buttonStyle(.link)
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.bottom, 16)
        }
        .background { DecorativeCircles() }
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

/// White rounded tile with the flame logo.
private struct AppIconTile: View {
    var body: some View {
        Image(systemName: "flame")
            .font(.system(size: 24, weight: .semibold))
            .foregroundStyle(Theme.Colors.sangria)
            .frame(width: 45, height: 45)
            .background(Theme.Colors.blue, in: .circle)
            .frame(width: 77, height: 77)
            .background(Theme.Colors.background, in: .rect(cornerRadius: 18))
            .overlay {
                RoundedRectangle(cornerRadius: 18)
                    .stroke(Theme.Colors.sangria, lineWidth: 1)
            }
            .shadow(color: Theme.Colors.sangria.opacity(0.12), radius: 10, y: 4)
            .accessibilityHidden(true)
    }
}

/// Decorative feature tile. Not interactive.
private struct FeatureTile: View {
    let title: LocalizedStringKey
    let systemImage: String
    let fill: Color
    let border: Color

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: systemImage)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Theme.Colors.sangria)
                .frame(width: 28, height: 28)
                .background(Theme.Colors.background, in: .circle)
                .accessibilityHidden(true)
            Text(title)
                .font(Theme.Fonts.label)
                .foregroundStyle(Theme.Colors.brown)
        }
        .frame(maxWidth: .infinity, minHeight: 92)
        .background(fill, in: .rect(cornerRadius: Theme.Layout.tileRadius))
        .overlay {
            RoundedRectangle(cornerRadius: Theme.Layout.tileRadius)
                .stroke(border, lineWidth: 1)
        }
    }
}

/// Soft background circles: blue + small pink at top right, pink at bottom left.
private struct DecorativeCircles: View {
    var body: some View {
        ZStack {
            Theme.Colors.background

            Circle()
                .fill(Theme.Colors.blue.opacity(0.33))
                .frame(width: 232, height: 232)
                .offset(x: 40, y: -55)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)

            Circle()
                .fill(Theme.Colors.pink.opacity(0.3))
                .frame(width: 90, height: 90)
                .offset(x: -42, y: 151)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)

            Circle()
                .fill(Theme.Colors.pink.opacity(0.4))
                .frame(width: 182, height: 182)
                .offset(x: -71, y: -164)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
    }
}

#Preview {
    NavigationStack {
        WelcomeView(onGetStarted: {}, onSignIn: {})
    }
}
