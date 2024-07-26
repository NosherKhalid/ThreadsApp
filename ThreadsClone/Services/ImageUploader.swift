//
//  ImageUploader.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/24/24.
//


import UIKit
import Firebase
import FirebaseStorage
import SwiftUI

struct ImageUploader {
//    static func uploadImage(with image: Data, completion: @escaping(String) -> Void) {
//        let imageData = image
//        let fileName = UUID().uuidString
//        let storageRef = Storage.storage().reference(withPath: "/profile_images/\(fileName)")
//        storageRef.putData (imageData, metadata: nil) { (metadata, error) in
//            if let error = error {
//                print("Error uploading image to Firebase: \(error.localizedDescription)")
//                return
//            }
//            print("Image successfully uploaded to Firebase!")
//        }
//        
//        storageRef.downloadURL { url, error in
//            guard let imageUrl = url?.absoluteString else { return }
//            completion(imageUrl)
//        }
//    }
    
    static func uploadImage(with image: Data) async throws -> String? {
        let imageData = image
        let fileName = UUID().uuidString
        let storageRef = Storage.storage().reference(withPath: "/profile_images/\(fileName)")
        
        do {
            _ = try await storageRef.putDataAsync(imageData)
            let url = try await storageRef.downloadURL()
            return url.absoluteString
            
        } catch {
            debugPrint("DEBUG: Error uploading image to firebase \(error.localizedDescription)")
            return nil
        }
    }
}
