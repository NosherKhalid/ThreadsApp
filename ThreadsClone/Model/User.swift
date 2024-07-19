//
//  User.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/19/24.
//

import Foundation

struct User: Identifiable, Encodable {
    var id: String
    let userName: String
    let email: String
    let fullName: String
    var bio: String?
    var profileImageUrl: String?
}
