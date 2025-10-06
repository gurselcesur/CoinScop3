//
//  AuthModel.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 15.09.2025.
//

import Foundation
import FirebaseAuth

final class AuthenticationManager {
    
    static let shared = AuthenticationManager()
    private init() { }
    
    func getAuthenticatedUser() throws -> AuthDataResultModel {
        guard let user = Auth.auth().currentUser else {
            throw URLError(.badServerResponse)
        }
        
        return AuthDataResultModel(user: user)
    }
    
    // firebase documentation
    func createUser(email: String, password: String) async throws -> AuthDataResultModel {
        let autDataResult = try await Auth.auth().createUser(withEmail: email, password: password)
        return AuthDataResultModel(user: autDataResult.user)
    }
    
    @discardableResult
    func signInUser(email: String, password: String) async throws -> AuthDataResultModel{
        let authDataResult = try await Auth.auth().signIn(withEmail: email, password: password)
        return AuthDataResultModel(user: authDataResult.user)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    func deleteAccount() async throws {
          guard let user = Auth.auth().currentUser else {
              throw URLError(.badURL)
          }
          do {
              try await user.delete()
          } catch {
              print("deleteAccount\(error.localizedDescription)")
          }
      }
}
