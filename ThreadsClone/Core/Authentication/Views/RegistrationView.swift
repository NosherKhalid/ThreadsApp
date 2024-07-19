//
//  RegistrationView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/11/24.
//

import SwiftUI

struct RegistrationView: View {
    
    @StateObject private var viewModel = RegistrationViewModel()
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                Image("threads_icon")
                    .resizable()
                    .frame(width: 120, height: 120)
                VStack(spacing: 10) {
                    TextField("Enter your email", text: $viewModel.email)
                        .autocapitalization(.none)
                        .modifier(ThreadsTextFieldModifier())
                    SecureField("Enter your password", text: $viewModel.password)
                        .modifier(ThreadsTextFieldModifier())
                    TextField("Enter your username", text: $viewModel.username)
                        .autocapitalization(.none)
                        .modifier(ThreadsTextFieldModifier())
                    TextField("Enter your fullname", text: $viewModel.fullname)
                        .autocapitalization(.none)
                        .modifier(ThreadsTextFieldModifier())
                }
                
                Button(action: {
                    Task {
                        try await viewModel.createUser()
                    }
                }, label: {
                    Text("Sign Up")
                })
                .frame(maxWidth: .infinity, maxHeight: 44)
                .fontWeight(.semibold)
                .foregroundStyle(.white)
                .background(Color(.darkGray))
                .cornerRadius(10)
                .padding(.horizontal)
                
                Spacer()
                Divider()
                Button(action: {
                    dismiss()
                }, label: {
                    HStack(spacing: 2) {
                        Text("Already have an account?")
                            .font(.subheadline)
                            .foregroundStyle(.black)
                        Text("Sign In")
                            .font(.footnote)
                            .foregroundStyle(.black)
                            .fontWeight(.semibold)
                    }
                })
            }
        }
    }
}

#Preview {
    RegistrationView()
}
