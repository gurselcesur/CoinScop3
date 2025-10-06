//
//  SettingsView.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 11.09.2025.
//

import SwiftUI
import Combine

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @StateObject private var viewModel = SettingsViewModel()
    @Binding var showSignInView : Bool
    var body: some View {
        List {
            Toggle(isOn: $isDarkMode) {
                Label("Dark Mode", systemImage: "moon.fill")
            }
            
            Button("Sign Out") {
                Task {
                    do {
                        try viewModel.logOut()
                        showSignInView = true
                    } catch {
                        print("Sign Out\(error)")
                    }
                }
            }
            Button(role: .destructive) {
                Task {
                    do {
                        try await viewModel.deleteAccount()
                        showSignInView = true
                        
                    } catch {
                        print("Delete Account\(error)")
                    }
                }
            } label: {
                Text("Delete Account")
            }

        }
        
        .navigationTitle("Settings")
    }
}

#Preview {
    NavigationStack {
        SettingsView(showSignInView: .constant(false))
    }
}
