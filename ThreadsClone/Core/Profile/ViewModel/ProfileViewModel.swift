//
//  ProfileViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import Combine

class ProfileViewModel: ObservableObject {
    
    @Published var currentUser: User?
    private var cancellables = Set<AnyCancellable>()
    
    init(){
        setUpSubscribers()
    }
    
    private func setUpSubscribers() {
        UserService.shared.$currentUser
            .receive(on: RunLoop.main)
            .sink { user in
                self.currentUser = user
                print("DEBUG: User Info in viewModel is: \(String(describing: self.currentUser))")
            }
            .store(in: &cancellables)
    }
    
    func signOutUser() async {
        await AuthService.shared.signOutUser()
    }
    
    @MainActor
    func getUserData() async throws {
        try await UserService.shared.getUserData()
    }
}
