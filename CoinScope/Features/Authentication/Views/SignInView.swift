//
//  ContentView.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 4.09.2025.
//

import SwiftUI
import Combine

struct SignInView: View {
    
    @StateObject private var signInViewModel = SignInViewModel()
    @Binding var showSignInView : Bool
    @State private var showErrorAlert = false
        
    var body: some View {
        
        NavigationStack {
            VStack {
                VStack {
                    Image(systemName: "dot.scope")
                        .font(.system(size: 108))
                        .foregroundColor(.blue)
                        .contentTransition(.symbolEffect(.replace))
                        .padding(.bottom)
                        .symbolEffect(.rotate.byLayer, options: .nonRepeating)
                    Text("Sign In to ")
                        .font(.largeTitle)
                    + Text("CoinScope")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Beyond Numbers. Into Details.")
                        .font(.subheadline)
                }
                
                Spacer()
                
                VStack{
                    TextField("Email", text: $signInViewModel.email)
                        .padding()
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1))
                    SecureField("Password", text: $signInViewModel.password)
                        .padding()
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1))
                        .padding(.bottom)
                    
                    
                    VStack {
                        Button(action: {}) {
                            Text("Sign In")
                                .frame(maxWidth: .infinity)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.accentColor)
                                .cornerRadius(8)
                            
                        }
                        NavigationLink(destination: SignUpView()){
                            Text("Have no account? ").foregroundColor(.primary) +
                            Text("Sign Up").foregroundColor(.accentColor).fontWeight(.bold)
                        }
                    }
                }
                .padding(.horizontal,32)
            }
            .padding(.vertical,64)
        }

    }
}

#Preview {
    SignInView(showSignInView: .constant(false))
}
