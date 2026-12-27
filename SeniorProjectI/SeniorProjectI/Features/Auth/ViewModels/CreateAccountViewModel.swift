//
//  CreateAccountViewModel.swift
//  SeniorProjectI
//

import Foundation

@Observable
final class CreateAccountViewModel {
    var name = ""
    var email = ""
    var password = ""
    var confirmPassword = ""
    var showPassword = false

    var hasTriedSubmit = false

    /// Loose check: something@something.something. The backend does real validation.
    var isEmailValid: Bool {
        email.wholeMatch(of: /[^@\s]+@[^@\s]+\.[^@\s]+/) != nil
    }
    var isPasswordValid: Bool { password.count >= Self.minimumPasswordLength }
    var canSubmit: Bool { isEmailValid && isPasswordValid }

    var emailError: String? {
        hasTriedSubmit && !isEmailValid ? "Enter a valid email address." : nil
    }
    var passwordError: String? {
        hasTriedSubmit && !isPasswordValid ? "Use at least 8 characters." : nil
    }

    static let minimumPasswordLength = 8

    var canContinue: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
            && isEmailValid
            && password.count >= Self.minimumPasswordLength
            && password == confirmPassword
    }

    func createAccount() {
        // TODO: Call the auth service once Services/ provides one.
    }

    func signInWithApple() {
        // TODO: Sign in with Apple.
    }

    func signInWithGoogle() {
        // TODO: Sign in with Google.
    }
}
