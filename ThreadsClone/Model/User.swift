//
//  User.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/19/24.
//

import Foundation

struct User: Identifiable, Codable, Hashable {
    var id: String
    let userName: String
    let email: String
    let fullName: String
    var bio: String?
    var profileImageUrl: String?
}


extension User {
    static var mockUser: User {
        return User(id: UUID().uuidString, userName: "Ava", email: "avamax@abc.com", fullName: "Ava Max", profileImageUrl: Constants.randomImage)
    }
}
