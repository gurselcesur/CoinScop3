//
//  SignUpViewModel.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 11.09.2025.
//

import Foundation
import Combine

final class SignUpViewModel: ObservableObject {
    
    @Published var email = ""
    @Published var password = ""
    @Published var passwordConfirmation = ""
    
    func signUp() async throws {
        
    }
    
}
