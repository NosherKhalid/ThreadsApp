//
//  ProfileViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/18/24.
//

import Foundation


class ProfileViewModel: ObservableObject {

    func signOutUser() async {
        await AuthService.shared.signOutUser()
    }
}
