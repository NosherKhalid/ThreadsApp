//
//  ThreadService.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/27/24.
//

import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift
import Firebase

struct ThreadService {
    
    static func fetchThreads() async throws -> [Thread] {
        let querySnapshot = try await Firestore.firestore().collection("threads").order(by: "timeStamp", descending: true).getDocuments()
        return querySnapshot.documents.compactMap({ thread in
            try? thread.data(as: Thread.self)
        })
    }
    
    static func uploadThread(thread: Thread) async throws {
        let result = try Firestore.Encoder().encode(thread)
        try await Firestore.firestore().collection("threads").addDocument(data: result)
    }
    
    static func fetchUserThreads(uid: String) async throws -> [Thread] {
        let querySnapshot = try await Firestore.firestore().collection("threads").whereField("ownerUid", isEqualTo: uid).getDocuments()
        let threads = querySnapshot.documents.compactMap({ thread in
            try? thread.data(as: Thread.self)
        })
        return threads.sorted(by: {$0.timeStamp.dateValue() < $1.timeStamp.dateValue()})
    }
}
