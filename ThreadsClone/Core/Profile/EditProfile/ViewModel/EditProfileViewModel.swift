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
    
    func uploadUserData() async {
        try? await uploadProfileImage()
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
    
    func uploadProfileImage() async throws  {
        do {
            guard let imageData = self.uiimage?.jpegData(compressionQuality: 0.25) else { return }
            guard let imageUrl = try? await ImageUploader.uploadImage(with: imageData) else {
                return }
            try await UserService.shared.updateProfileImage(imageUrl: imageUrl)
            debugPrint("DEBUG: Image uploaded successfully to firebase")
        } catch {
            debugPrint("DEBUG: Error uploading image to firebase \(error.localizedDescription)")
        }
    }
}
