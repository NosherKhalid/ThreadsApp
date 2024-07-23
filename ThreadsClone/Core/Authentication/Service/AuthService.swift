//
//  FirebaseManagerr.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import Firebase
import FirebaseFirestore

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
            try await UserService.shared.fetchCurrentUser()
            debugPrint("DEBUG: User signed in")
        } catch {
            debugPrint("DEBUG: Cannot Sign in \(error.localizedDescription)")
        }
    }
    
    func signOutUser() async  {
        try? Auth.auth().signOut()
        self.userSession = nil
        UserService.shared.reset()
    }
    
    func createUser(email: String, password: String, username: String, fullName: String) async throws {
        do {
            let result =  try await Auth.auth().createUser(withEmail: email.lowercased(), password: password)
            self.userSession = result.user
            try await uploadUserData(id: result.user.uid, email: email, username: username, fullName: fullName)
        } catch {
            debugPrint("DEBUG: Error creating user \(error.localizedDescription)")
        }
    }
    
    private func uploadUserData(id: String, email: String, username: String, fullName: String) async throws {
        let user = User(id: id, userName: username, email: email, fullName: fullName)
        guard let result = try? Firestore.Encoder().encode(user) else { return }
        try? await Firestore.firestore().collection("users").document(id).setData(result)
        UserService.shared.currentUser = user
    }
}
