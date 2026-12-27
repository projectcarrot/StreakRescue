//
//  Theme.swift
//  SeniorProjectI
//
//  Design tokens from the Figma mockups. Add tokens here as new screens need them.
//

import SwiftUI

enum Theme {

    // MARK: - Colors

    enum Colors {
        /// Buttons, links, selected states, accent borders.
        static let sangria = Color(hex: 0x940501)
        /// Titles and primary text.
        static let brown = Color(hex: 0x48261D)
        /// Subtitles and secondary text.
        static let brownSecondary = Color(hex: 0x7A625B)
        /// Health habits.
        static let blue = Color(hex: 0x95BBEA)
        /// Academic habits.
        static let pink = Color(hex: 0xFFA9A9)

        static let background = Color.white
    }

    // MARK: - Fonts

    /// Plus Jakarta Sans. Sizes scale with Dynamic Type via `relativeTo:`.
    enum Fonts {
        enum Weight: String {
            case regular = "PlusJakartaSans-Regular"
            case medium = "PlusJakartaSans-Medium"
            case semiBold = "PlusJakartaSans-SemiBold"
            case bold = "PlusJakartaSans-Bold"
            case extraBold = "PlusJakartaSans-ExtraBold"
        }

        static func jakarta(_ weight: Weight, size: CGFloat, relativeTo style: Font.TextStyle = .body) -> Font {
            .custom(weight.rawValue, size: size, relativeTo: style)
        }

        /// Large screen titles, e.g. "StreakRescue".
        static let display = jakarta(.extraBold, size: 40, relativeTo: .largeTitle)
        static let body = jakarta(.regular, size: 17, relativeTo: .body)
        static let button = jakarta(.bold, size: 17, relativeTo: .headline)
        static let link = jakarta(.semiBold, size: 16, relativeTo: .callout)
        static let label = jakarta(.semiBold, size: 13, relativeTo: .footnote)
    }

    // MARK: - Layout

    enum Layout {
        /// Horizontal margin for full-screen content.
        static let screenPadding: CGFloat = 28
        static let buttonHeight: CGFloat = 56
        static let buttonRadius: CGFloat = 14
        static let tileRadius: CGFloat = 14
    }
}
