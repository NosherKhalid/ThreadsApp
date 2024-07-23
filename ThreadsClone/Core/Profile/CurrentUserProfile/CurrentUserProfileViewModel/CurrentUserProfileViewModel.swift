//
//  CurrentUserProfileViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import Foundation
import Combine
import PhotosUI
import SwiftUI

class CurrentUserProfileViewModel: ObservableObject {
    
    @Published var currentUser: User?
    private var cancellables = Set<AnyCancellable>()
    @Published var imageItem: PhotosPickerItem?
    @Published var profileImage: Image?
    
    init(){
        setUpSubscribers()
    }
    
    private func setUpSubscribers() {
        UserService.shared.$currentUser
            .receive(on: RunLoop.main)
            .sink { user in
                self.currentUser = user
            }
            .store(in: &cancellables)
    }
    
    func signOutUser() async {
        await AuthService.shared.signOutUser()
    }
    
    @MainActor 
    func getUserData() async throws {
        try await UserService.shared.fetchCurrentUser()
    }
    
    @MainActor
    func loadProfileImage() async throws {
        do {
            if let loaded = try await imageItem?.loadTransferable(type: Image.self){
                profileImage = loaded
            }
        } catch {
            debugPrint("DEBUG: Image loading failed \(error.localizedDescription)")
        }
    }
}
