//
//  ThreadService.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/27/24.
//

import Foundation
import FirebaseFirestore
import FirebaseFirestoreSwift

struct ThreadService {
    static func uploadThread(thread: Thread) async throws {
        let result = try Firestore.Encoder().encode(thread)
        try await Firestore.firestore().collection("threads").addDocument(data: result)
    }
}
