//
//  AuthModel.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 5.09.2025.
//
import FirebaseAuth
import Combine

final class SignInViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    
    func signIn() async throws {
        guard !email.isEmpty, !password.isEmpty else {
            print("email veya şifre yok")
            return
        }
        try await AuthenticationManager.shared.signInUser(email: email, password: password)
    }
}

