//
//  EditProfileViewModel.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/24/24.
//

import Foundation
import PhotosUI
import SwiftUI
import FirebaseFirestore

class EditProfileViewModel: ObservableObject {
    var user: User
    @Published var imageItem: PhotosPickerItem?
    @Published var profileImage: Image?
    private var uiimage: UIImage?
    
    init(user: User) {
        self.user = user
    }
    
    @MainActor
    func loadProfileImage() async throws {
        do {
            if let data = try await imageItem?.loadTransferable(type: Data.self){
                uiimage = UIImage(data: data)
                guard let uiimage else { return }
                profileImage = Image(uiImage: uiimage)
            }
        } catch {
            debugPrint("DEBUG: Image loading failed \(error.localizedDescription)")
        }
    }
    
    func uploadProfileImage() async {
        guard let imageData = self.uiimage?.jpegData(compressionQuality: 0.5) else { return }
        ImageUploader.uploadImage(with: imageData) { url in
            Firestore.firestore().collection("users").document(self.user.id).updateData(["profileImageUrl": url]) { _ in
                debugPrint("DEBUG: Iamge successfully updated")
            }
        }
    }
}
