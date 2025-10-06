//
//  ContentView.swift
//  CoinScope
//
//  Created by Gürsel Cesur on 4.09.2025.
//

import SwiftUI
import Combine

struct SignUpView: View {
    
    @StateObject private var signUpViewModel = SignUpViewModel()
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var viewModel: SignUpViewModel
    
    var body: some View {
        NavigationStack{
            VStack {
                VStack(alignment: .center) {
                    Image(systemName: "dot.scope")
                        .font(.system(size: 108))
                        .foregroundColor(.blue)
                        .contentTransition(.symbolEffect(.replace))
                        .padding(.bottom)
                        .symbolEffect(.rotate.byLayer, options: .nonRepeating)
                    Text("Sign up to ")
                        .font(.largeTitle)
                    + Text("CoinScope")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    Text("Beyond Numbers. Into Details.")
                        .font(.subheadline)
                }
                
                Spacer()
                
                VStack{
                    TextField("Email", text: $signUpViewModel.email)
                        .padding()
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1))
                    SecureField("Password", text: $signUpViewModel.password)
                        .padding()
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1))
                    SecureField("Password Confirmation", text: $signUpViewModel.passwordConfirmation)
                        .padding()
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.accentColor, lineWidth: 1))
                        .padding(.bottom)
                    
                    VStack {
                        Button(action: {}) {
                            Text("Sign Up")
                                .frame(maxWidth: .infinity)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.accentColor)
                                .cornerRadius(8)
                        }
                        Button(action: {dismiss()}) {
                            Text("Have an account? ").foregroundColor(.primary) +
                            Text("Sign In").foregroundColor(.blue).fontWeight(.bold)
                        }
                    }
                }
                .padding(.horizontal,32)
            }
            .toolbar(.hidden, for: .navigationBar)
            .padding(.vertical,64)
        }
    }
}

#Preview {
    SignUpView()
        .environmentObject(SignUpViewModel())
}
