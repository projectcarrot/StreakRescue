//
//  SignInViewModel.swift
//  SeniorProjectI
//
//  Created by c on 28/12/2569 BE.
//


import Observation

@Observable
final class SignInViewModel {
    var email = ""
    var password = ""
    var hasTriedSubmit = false

    var isEmailValid: Bool {
        email.wholeMatch(of: /[^@\s]+@[^@\s]+\.[^@\s]+/) != nil
    }
    var canSubmit: Bool { isEmailValid && !password.isEmpty }

    var emailError: String? {
        hasTriedSubmit && !isEmailValid ? "Enter a valid email address." : nil
    }
    var passwordError: String? {
        hasTriedSubmit && password.isEmpty ? "Enter your password." : nil
    }

    func signIn() { /* TODO(M2): Supabase sign-in */ }
}
