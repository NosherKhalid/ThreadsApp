//
//  FirebaseManagerr.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import Firebase

class AuthService {
    
    @Published var userSession: FirebaseAuth.User?
    static let shared = AuthService()
    
    private init () {
        self.userSession = Auth.auth().currentUser
    }
    
    func signInUser(email: String, password: String) async throws {
        do {
            let result = try await Auth.auth().signIn(withEmail: email.lowercased(), password: password)
            self.userSession = result.user
            debugPrint("DEBUG: User signed in")
        } catch {
            debugPrint("DEBUG: Cannot Sign in \(error.localizedDescription)")
        }
    }
    
    func signOutUser() async  {
        try? Auth.auth().signOut()
        self.userSession = nil
    }
    
    func createUser(email: String, password: String, username: String, fullName: String) async throws {
        do {
            let result =  try await Auth.auth().createUser(withEmail: email.lowercased(), password: password)
            self.userSession = result.user
            debugPrint("DEBUG: User created \(result.user.uid)")
        } catch {
            debugPrint("DEBUG: Error creating user \(error.localizedDescription)")
        }
    }
}
