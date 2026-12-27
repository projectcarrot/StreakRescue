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

    static let minimumPasswordLength = 8

    var canContinue: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty
            && isEmailValid
            && password.count >= Self.minimumPasswordLength
            && password == confirmPassword
    }

    /// Loose check: something@something.something. The backend does real validation.
    private var isEmailValid: Bool {
        let parts = email.trimmingCharacters(in: .whitespaces).split(separator: "@")
        return parts.count == 2 && !parts[0].isEmpty && parts[1].contains(".")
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
