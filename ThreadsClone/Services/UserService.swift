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
            try await fetchCurrentUser()
        }
    }
    
    func fetchAllUsers() async throws -> [User] {
        let currentUserId = Auth.auth().currentUser?.uid
        let querySnapshot = try await Firestore.firestore().collection("users").getDocuments()
        return querySnapshot.documents.compactMap({ docUser in
            try? docUser.data(as: User.self)
        }).filter { user in
            user.id != currentUserId
        }
    }
    
    func fetchCurrentUser() async throws {
        guard let docId = Auth.auth().currentUser?.uid else { return }
        let docRef = Firestore.firestore().collection("users").document(docId)
        do {
            self.currentUser = try await docRef.getDocument(as: User.self)
        } catch {
            debugPrint("DEBUG: Error in fetching user data \(error.localizedDescription)")
        }
    }
    
    func updateProfileImage(imageUrl: String) async throws {
        guard let currentUserId = Auth.auth().currentUser?.uid else { return }
        try await Firestore.firestore().collection("users").document(currentUserId).updateData(["profileImageUrl": imageUrl])
        try await fetchCurrentUser()
    }
    
    func reset(){
        self.currentUser = nil
    }
    
    
    
}
