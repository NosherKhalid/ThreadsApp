//
//  FirebaseManagerr.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import Firebase

class AuthService {
    
    static let shared = AuthService()
    private init () {}
    
    func createUser(email: String, password: String, username: String, fullName: String) async throws {
        do {
            let result =  try await Auth.auth().createUser(withEmail: email, password: password)
            debugPrint("DEBUG: User created \(result.user.uid)")
        } catch {
            debugPrint("DEBUG: Error creating user \(error.localizedDescription)")
        }
    }
}
