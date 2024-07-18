//
//  LoginViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation

class LoginViewModel: ObservableObject {
        
    @Published var email: String = ""
    @Published var password: String = ""
    
    @MainActor
    func signInUser() async throws {
        try await AuthService.shared.signInUser(email: email, password: password)
    }
}
