//
//  Thread.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/27/24.
//

import Foundation
import FirebaseFirestore

struct Thread: Identifiable, Codable {
    @DocumentID var threadId: String?
    let ownerUid: String
    let caption: String
    let timeStamp: Timestamp
    var likes: Int
    var user: User?
    
    var id: String {
        return threadId ?? UUID().uuidString
    }
}
