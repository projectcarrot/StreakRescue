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
        /// Light outline for input fields, outlined buttons, and dividers.
        static let border = brown.opacity(0.15)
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
        /// Screen titles, e.g. "Create account".
        static let title = jakarta(.extraBold, size: 32, relativeTo: .title)
        static let body = jakarta(.regular, size: 17, relativeTo: .body)
        /// Text typed into input fields and small body copy.
        static let input = jakarta(.regular, size: 15, relativeTo: .subheadline)
        static let button = jakarta(.bold, size: 17, relativeTo: .headline)
        static let link = jakarta(.semiBold, size: 16, relativeTo: .callout)
        static let label = jakarta(.semiBold, size: 13, relativeTo: .footnote)
        /// Card headings, e.g. "Class schedule".
        static let cardTitle = jakarta(.semiBold, size: 16, relativeTo: .headline)
        /// Small hints, e.g. "Pick any".
        static let caption = jakarta(.regular, size: 13, relativeTo: .footnote)
        /// Selectable chip text.
        static let chip = jakarta(.medium, size: 15, relativeTo: .subheadline)
        /// Uppercase section headers, e.g. "HEALTH".
        static let sectionHeader = jakarta(.bold, size: 14, relativeTo: .subheadline)
        /// Setup step indicator labels.
        static let stepLabel = jakarta(.medium, size: 12, relativeTo: .caption)
        /// Small chips, e.g. time-of-day options on goal cards.
        static let chipSmall = jakarta(.semiBold, size: 13, relativeTo: .footnote)
        /// Uppercase tags, e.g. "YOUR GOAL".
        static let tag = jakarta(.bold, size: 11, relativeTo: .caption2)
        /// Large goal values, e.g. "8,000 steps".
        static let goalValue = jakarta(.bold, size: 24, relativeTo: .title2)
    }

    // MARK: - Layout

    enum Layout {
        /// Horizontal margin for full-screen content.
        static let screenPadding: CGFloat = 28
        /// Slightly narrower margin for the card-heavy setup steps.
        static let setupPadding: CGFloat = 22
        static let buttonHeight: CGFloat = 56
        static let buttonRadius: CGFloat = 14
        static let tileRadius: CGFloat = 14
        static let fieldHeight: CGFloat = 48
        static let fieldRadius: CGFloat = 12
        static let cardRadius: CGFloat = 16
    }
}
