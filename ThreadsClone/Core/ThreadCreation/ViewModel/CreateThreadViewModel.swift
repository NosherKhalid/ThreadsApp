//
//  CreateThreadViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/27/24.
//

import Foundation
import Firebase
import Combine

class CreateThreadViewModel: ObservableObject {
    
    @Published var caption: String = ""
    @Published var user: User?
    var cancellables = Set<AnyCancellable>()
    
    init() {
        setupSubscribers()
    }
    
    func setupSubscribers() {
        UserService.shared.$currentUser
            .receive(on: RunLoop.main)
            .sink { user in
            self.user = user
        }
            .store(in: &cancellables)
    }
    
    func createThread() async throws {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        let thread = Thread(ownerUid: uid, caption: caption, timeStamp: Timestamp(), likes: 0)
        try await ThreadService.uploadThread(thread: thread)
    }
}
