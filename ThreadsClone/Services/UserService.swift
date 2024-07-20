//
//  UserService.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/20/24.
//

import Foundation
import FirebaseFirestore
import Firebase

class UserService {
    
    @Published var currentUser: User?
    static let shared = UserService()
    
    private init() {
        Task {
            try await getUserData()
        }
    }
    
    func getUserData() async throws {
        guard let docId = Auth.auth().currentUser?.uid else { return }
        let docRef = Firestore.firestore().collection("users").document(docId)
        do {
            self.currentUser = try await docRef.getDocument(as: User.self)
            debugPrint("DEBUG: User Info is: \(String(describing: self.currentUser))")
        } catch {
            debugPrint("DEBUG: Error in fetching user data \(error.localizedDescription)")
        }
    }
    
    func reset(){
        self.currentUser = nil
    }
    
}
