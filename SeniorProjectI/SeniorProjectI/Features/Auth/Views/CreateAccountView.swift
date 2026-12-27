//
//  CreateAccountView.swift
//  SeniorProjectI
//

import SwiftUI

struct CreateAccountView: View {
    /// Owned by OnboardingViewModel so typed values survive navigating back.
    @Bindable var viewModel: CreateAccountViewModel
    @FocusState private var focusedField: Field?
    @Environment(\.dismiss) private var dismiss

    let onContinue: () -> Void

    private enum Field: Hashable {
        case name, email, password, confirmPassword
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                BackButton { dismiss() }
                    .padding(.bottom, 28)

                Text("Create account")
                    .font(Theme.Fonts.title)
                    .tracking(-0.5)
                    .foregroundStyle(Theme.Colors.brown)
                    .padding(.bottom, 32)

                VStack(spacing: 16) {
                    InputField(
                        label: "Name",
                        placeholder: "Your name",
                        systemImage: "person",
                        text: $viewModel.name,
                        isFocused: focusedField == .name
                    )
                    .focused($focusedField, equals: .name)
                    .textContentType(.name)
                    .submitLabel(.next)

                    // Field + its error share a stack so the error sits close and left-aligned.
                    VStack(alignment: .leading, spacing: 6) {
                        InputField(
                            label: "Email address",
                            placeholder: "you@example.com",
                            systemImage: "envelope",
                            text: $viewModel.email,
                            isFocused: focusedField == .email
                        )
                        .focused($focusedField, equals: .email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.next)

                        if let error = viewModel.emailError {
                            Text(error)
                                .font(Theme.Fonts.caption)
                                .foregroundStyle(Theme.Colors.sangria)
                        }
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        InputField(
                            label: "Password",
                            placeholder: "At least 8 characters",
                            systemImage: "lock",
                            text: $viewModel.password,
                            isSecure: !viewModel.showPassword,
                            isFocused: focusedField == .password
                        )
                        .focused($focusedField, equals: .password)
                        .textContentType(.newPassword)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.next)

                        if let error = viewModel.passwordError {
                            Text(error)
                                .font(Theme.Fonts.caption)
                                .foregroundStyle(Theme.Colors.sangria)
                        }
                    }

                    InputField(
                        label: "Confirm password",
                        placeholder: "Re-enter your password",
                        systemImage: "lock",
                        text: $viewModel.confirmPassword,
                        isSecure: !viewModel.showPassword,
                        isFocused: focusedField == .confirmPassword
                    )
                    .focused($focusedField, equals: .confirmPassword)
                    .textContentType(.newPassword)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.done)
                }
                .onSubmit(focusNextField)
                .padding(.bottom, 16)

                Toggle("Show password", isOn: $viewModel.showPassword)
                    .toggleStyle(.checkbox)
                    .padding(.bottom, 28)

                Button("Continue") {
                    viewModel.hasTriedSubmit = true
                    guard viewModel.canContinue else { return }
                    viewModel.createAccount()
                    onContinue()
                }
                .buttonStyle(.primary)
                .padding(.bottom, 24)

                OrDivider()
                    .padding(.bottom, 24)

                HStack(spacing: 12) {
                    Button { viewModel.signInWithApple() } label: {
                        Label("Sign in with Apple", systemImage: "apple.logo")
                    }
                    Button { viewModel.signInWithGoogle() } label: {
                        // TODO: Replace "G" with the official Google logo asset.
                        HStack(spacing: 6) {
                            Text(verbatim: "G")
                                .font(Theme.Fonts.jakarta(.extraBold, size: 15))
                                .foregroundStyle(Theme.Colors.blue)
                                .accessibilityHidden(true)
                            Text("Sign in with Google")
                        }
                    }
                }
                .buttonStyle(OutlinedButtonStyle())
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollDismissesKeyboard(.interactively)
        .background(Theme.Colors.background)
        .toolbarVisibility(.hidden, for: .navigationBar)
    }

    private func focusNextField() {
        switch focusedField {
        case .name: focusedField = .email
        case .email: focusedField = .password
        case .password: focusedField = .confirmPassword
        case .confirmPassword, nil: focusedField = nil
        }
    }
}

/// Circular back button from the mockup.
private struct BackButton: View {
    let action: () -> Void

    var body: some View {
        Button { action() } label: {
            Image(systemName: "chevron.left")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Theme.Colors.brown)
                .frame(width: 40, height: 40)
                .background(Theme.Colors.background, in: .circle)
                .overlay { Circle().stroke(Theme.Colors.border, lineWidth: 1) }
        }
        .accessibilityLabel("Back")
    }
}

/// "—— or ——" separator.
private struct OrDivider: View {
    var body: some View {
        HStack(spacing: 12) {
            Rectangle().fill(Theme.Colors.border).frame(height: 1)
            Text("or")
                .font(Theme.Fonts.label)
                .foregroundStyle(Theme.Colors.brownSecondary)
            Rectangle().fill(Theme.Colors.border).frame(height: 1)
        }
    }
}

/// White button with a light outline (Apple / Google sign-in).
private struct OutlinedButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Theme.Fonts.label)
            .foregroundStyle(Theme.Colors.brown)
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .frame(maxWidth: .infinity, minHeight: Theme.Layout.fieldHeight)
            .padding(.horizontal, 8)
            .background(Theme.Colors.background, in: .rect(cornerRadius: Theme.Layout.buttonRadius))
            .overlay {
                RoundedRectangle(cornerRadius: Theme.Layout.buttonRadius)
                    .stroke(Theme.Colors.border, lineWidth: 1)
            }
            .opacity(configuration.isPressed ? 0.6 : 1)
    }
}

#Preview {
    NavigationStack {
        CreateAccountView(viewModel: CreateAccountViewModel()) {}
    }
}
