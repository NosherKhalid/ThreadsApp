//
//  FeedViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/27/24.
//

import Foundation
import FirebaseFirestore


class FeedViewModel: ObservableObject {
    @Published var threads = [Thread]()
    
    init() {
        Task {
            try await self.fetchThreads()
        }
    }
    
    @MainActor
    func fetchThreads() async throws {
        threads = try await ThreadService.fetchThreads()
        try await fetchThreadUsers()
    }
    
    @MainActor
    func fetchThreadUsers() async throws {
        for (index, thread) in threads.enumerated() {
            let user = try await Firestore.firestore().collection("users").document(thread.ownerUid).getDocument().data(as: User.self)
            threads[index].user = user
        }
    }
}
