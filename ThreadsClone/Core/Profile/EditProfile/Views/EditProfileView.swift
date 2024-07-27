//
//  EditProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/16/24.
//

import SwiftUI
import PhotosUI

struct EditProfileView: View {
    
    @State private var link: String = ""
    @State private var bio: String = ""
    @State private var isProfilePrivate = false
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel: EditProfileViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .edgesIgnoringSafeArea([.horizontal, .bottom])
                VStack {
                    // Profile Name
                    VStack {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(viewModel.user.fullName)
                                    .fontWeight(.semibold)
                                Text(viewModel.user.userName)
                            }
                            Spacer()
                            PhotosPicker(selection: $viewModel.imageItem) {
                                if let image = viewModel.profileImage {
                                    image
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 40, height: 40)
                                        .clipShape(Circle())
                                }  else {
                                    ImageLoaderView(user: viewModel.user, size: .small)
                                }
                            }
                            .onChange(of: viewModel.imageItem) {
                                Task {
                                    try await viewModel.loadProfileImage()
                                }
                            }
                        }
                    }
                    Divider()
                    
                    //Bio
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Bio")
                                .fontWeight(.semibold)
                            TextField("Enter your bio", text: $bio)
                                .textFieldStyle(.automatic)
                        }
                        Spacer()
                    }
                    Divider()
                    
                    //link
                    VStack(alignment: .leading) {
                        Text("Link")
                            .fontWeight(.semibold)
                        TextField("Add link...", text: $link)
                            .textFieldStyle(.automatic)
                    }
                    Divider()
                    
                    // Private Profile
                    Toggle("Private Profile", isOn: $isProfilePrivate)
                }
                .font(.footnote)
                .padding()
                .background(.white)
                .cornerRadius(10)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.systemGray4), lineWidth: 1.0)
                }
                .padding()
            }
            .navigationTitle("Edit Profile").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        Task {
                             await viewModel.uploadUserData()
                        }
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    EditProfileView(viewModel: EditProfileViewModel(user: User.mockUser))
}
