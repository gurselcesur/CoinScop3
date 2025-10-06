//
//  Untitled.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 15.09.2025.
//

import SwiftUI
import Combine


@MainActor
final class SettingsViewModel : ObservableObject {
    
    func logOut() throws {
        try AuthenticationManager.shared.signOut()
    }
    
    func deleteAccount() async throws {
        try await AuthenticationManager.shared.deleteAccount()
    }
}
