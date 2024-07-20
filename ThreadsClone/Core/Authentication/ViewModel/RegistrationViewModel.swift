//
//  RegistrationViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import SwiftUI

class RegistrationViewModel: ObservableObject {
    
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var username: String = ""
    @Published var fullname: String = ""
    
    @MainActor
    func createUser() async throws {
        try await AuthService.shared.createUser(email: email,
                                                password: password,
                                                 username: username,
                                                fullName: fullname)
    }
}
