//
//  UserContentListViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/28/24.
//

import Foundation
import FirebaseFirestore

class UserContentListViewModel: ObservableObject {
    
    @Published var threads = [Thread]()
    var user: User
    
    init(user: User) {
        self.user = user
        Task { try await fetchUserThreads() }
    }
    
    @MainActor
    private func fetchUserThreads() async throws {
        threads = try await ThreadService.fetchUserThreads(uid: user.id)
        for (index, thread) in threads.enumerated() {
            threads[index].user = user
        }
    }
}
