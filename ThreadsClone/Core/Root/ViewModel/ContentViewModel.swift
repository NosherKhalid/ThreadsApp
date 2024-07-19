//
//  ContentViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation
import Firebase
import Combine

class ContentViewModel: ObservableObject {
    
    @Published var userSession: FirebaseAuth.User?
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        setUpSubscribers()
    }
    
    private func setUpSubscribers(){
        AuthService.shared.$userSession	
            .receive(on: RunLoop.main)
            .sink { [weak self] user in
            self?.userSession = user
        }
        .store(in: &cancellables)
    }
}
