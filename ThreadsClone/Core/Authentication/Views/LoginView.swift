//
//  LoginView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/11/24.
//

import SwiftUI

struct LoginView: View {
    
    @StateObject var viewModel = LoginViewModel()
   
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                Image("threads_icon")
                    .resizable()
                    .frame(width: 120, height: 120)
                VStack {
                    TextField("Enter your email", text: $viewModel.email)
                        .autocapitalization(.none)
                        .modifier(ThreadsTextFieldModifier())
                    Spacer()
                        .frame(height: 15)
                    SecureField("Enter your password", text: $viewModel.password)
                        .modifier(ThreadsTextFieldModifier())
                }
                HStack {
                    Spacer()
                    Button(action: {
                        //TODO: -
                    }, label: {
                        Text("Forgot Password?")
                            .font(.footnote)
                    })
                    .fontWeight(.semibold)
                    .foregroundStyle(.black)
                }
                .padding(.horizontal)
                
                Button(action: {
                    Task {
                        try await viewModel.signInUser()
                    }
                }, label: {
                    Text("Login")
                })
                .frame(maxWidth: .infinity, maxHeight: 44)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .background(Color(.darkGray))
                .cornerRadius(10)
                .padding(.horizontal)
                
                Spacer()
                Divider()
                NavigationLink {
                    RegistrationView()
                        .navigationBarBackButtonHidden(true)
                } label: {
                    HStack(spacing: 2) {
                        Text("Don't have an account?")
                            .font(.subheadline)
                            .foregroundStyle(.black)
                        Text("Sign Up")
                            .font(.footnote)
                            .foregroundStyle(.black)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
    }
}

#Preview {
    LoginView()
}
