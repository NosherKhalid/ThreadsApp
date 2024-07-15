//
//  RegistrationView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/11/24.
//

import SwiftUI

struct RegistrationView: View {
    
    @Environment(\.dismiss) var dismiss
    @State private  var email: String = ""
    @State private var password: String
    = ""
    @State private var username: String = ""
    @State private var fullname: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                Image("threads_icon")
                    .resizable()
                    .frame(width: 120, height: 120)
                VStack(spacing: 10) {
                    TextField("Enter your email", text: $email)
                        .modifier(ThreadsTextFieldModifier())
                    TextField("Enter your password", text: $password)
                        .modifier(ThreadsTextFieldModifier())
                    TextField("Enter your username", text: $username)
                        .modifier(ThreadsTextFieldModifier())
                    TextField("Enter your fullname", text: $fullname)
                        .modifier(ThreadsTextFieldModifier())
                }
                
                Button(action: {
                    //TODO: -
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
