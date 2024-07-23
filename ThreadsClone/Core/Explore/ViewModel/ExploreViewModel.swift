//
//  ExploreViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/20/24.
//

import Foundation

class ExploreViewModel: ObservableObject {
    
    @Published var users = [User]()
    
    init() {
        Task {
            try await fetchAllUsers()
        }
    }
    
    @MainActor
    func fetchAllUsers() async throws {
        users = try await UserService.shared.fetchAllUsers()
    }
}
