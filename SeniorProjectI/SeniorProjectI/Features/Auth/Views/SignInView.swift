//
//  SignInView.swift
//  SeniorProjectI
//

import SwiftUI

struct SignInView: View {
    /// Owned by OnboardingViewModel so typed values survive navigating back.
    @Bindable var viewModel: SignInViewModel
    /// Called after a successful sign-in.
    let onContinue: () -> Void
    @FocusState private var focusedField: Field?

    private enum Field: Hashable {
        case email, password
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("Sign in")
                    .font(Theme.Fonts.title)
                    .tracking(-0.5)
                    .foregroundStyle(Theme.Colors.brown)
                    .padding(.bottom, 32)

                VStack(spacing: 16) {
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
                            placeholder: "Your password",
                            systemImage: "lock",
                            text: $viewModel.password,
                            isSecure: true,
                            isFocused: focusedField == .password
                        )
                        .focused($focusedField, equals: .password)
                        .textContentType(.password)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.go)

                        if let error = viewModel.passwordError {
                            Text(error)
                                .font(Theme.Fonts.caption)
                                .foregroundStyle(Theme.Colors.sangria)
                        }
                    }
                }
                .onSubmit(handleSubmitKey)
                .padding(.bottom, 28)

                Button("Sign in", action: submit)
                    .buttonStyle(.primary)
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.top, 8)
            .padding(.bottom, 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollDismissesKeyboard(.interactively)
        .background(Theme.Colors.background)
    }

    /// Return on email moves to password; return on password submits.
    private func handleSubmitKey() {
        switch focusedField {
        case .email: focusedField = .password
        case .password, nil: submit()
        }
    }

    private func submit() {
        viewModel.hasTriedSubmit = true
        guard viewModel.canSubmit else { return }
        focusedField = nil
        viewModel.signIn()
        onContinue()
    }
}

#Preview {
    NavigationStack {
        SignInView(viewModel: SignInViewModel()) {}
    }
}
