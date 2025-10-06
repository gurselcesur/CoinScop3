//
//  Home.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 5.09.2025.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        TextField("Search", text: .constant(""))
        List {
            Text("Hello, World!")
        }
    }
}

#Preview {
    HomeView()
}
