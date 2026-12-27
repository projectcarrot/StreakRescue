//
//  InputField.swift
//  SeniorProjectI
//

import SwiftUI

/// Labeled text field with a leading icon. Border turns blue while focused.
struct InputField: View {
    let label: LocalizedStringKey
    let placeholder: LocalizedStringKey
    let systemImage: String
    @Binding var text: String
    var isSecure = false
    var isFocused = false

    private var prompt: Text {
        Text(placeholder).foregroundStyle(Theme.Colors.brownSecondary.opacity(0.7))
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(Theme.Fonts.label)
                .foregroundStyle(Theme.Colors.brown)

            HStack(spacing: 12) {
                Image(systemName: systemImage)
                    .font(.system(size: 15))
                    .foregroundStyle(Theme.Colors.blue)
                    .frame(width: 20)
                    .accessibilityHidden(true)

                Group {
                    if isSecure {
                        SecureField(label, text: $text, prompt: prompt)
                    } else {
                        TextField(label, text: $text, prompt: prompt)
                    }
                }
                .font(Theme.Fonts.input)
                .foregroundStyle(Theme.Colors.brown)
            }
            .padding(.horizontal, 16)
            .frame(minHeight: Theme.Layout.fieldHeight)
            .background(Theme.Colors.background, in: .rect(cornerRadius: Theme.Layout.fieldRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Theme.Layout.fieldRadius)
                    .stroke(isFocused ? Theme.Colors.blue : Theme.Colors.border, lineWidth: isFocused ? 2 : 1)
            }
        }
    }
}

/// Square checkbox; checked state uses the sangria fill.
struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack(spacing: 10) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(configuration.isOn ? Theme.Colors.sangria : Theme.Colors.background)
                    .stroke(configuration.isOn ? Theme.Colors.sangria : Theme.Colors.brownSecondary, lineWidth: 1)
                    .frame(width: 18, height: 18)
                    .overlay {
                        if configuration.isOn {
                            Image(systemName: "checkmark")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundStyle(.white)
                        }
                    }
                configuration.label
                    .font(Theme.Fonts.input)
                    .foregroundStyle(Theme.Colors.brown)
            }
        }
        .buttonStyle(.plain)
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }
        }
    }
}

extension ToggleStyle where Self == CheckboxToggleStyle {
    static var checkbox: CheckboxToggleStyle { CheckboxToggleStyle() }
}

#Preview {
    @Previewable @State var text = ""
    @Previewable @State var isOn = false
    VStack(spacing: 16) {
        InputField(label: "Name", placeholder: "Your name", systemImage: "person", text: $text)
        InputField(label: "Email", placeholder: "you@example.com", systemImage: "envelope", text: $text, isFocused: true)
        Toggle("Show password", isOn: $isOn).toggleStyle(.checkbox)
    }
    .padding()
}
