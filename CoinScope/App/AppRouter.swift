//
//  RootTabView.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 11.09.2025.
//

import SwiftUI
import Combine
import Foundation

struct AppRouter: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @State private var showSignInView : Bool = false
    
    var body: some View {
        TabView {
            NavigationStack { HomeView().navigationTitle("Home").navigationBarTitleDisplayMode(.inline)}
                .tabItem { Label("Home", systemImage: "house.fill") }

            NavigationStack { FavoritesView().navigationTitle("Favorites").navigationBarTitleDisplayMode(.inline) }
                .tabItem { Label("Favorites", systemImage: "star.fill") }

            NavigationStack { SettingsView(showSignInView: .constant(false)).navigationTitle("Settings").navigationBarTitleDisplayMode(.inline) }
                .tabItem { Label("Settings", systemImage: "gearshape.fill") }
        }
    }
}

#Preview {
    AppRouter()
}
