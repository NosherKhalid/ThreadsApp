//
//  CurrentUserProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
    @StateObject var viewModel = CurrentUserProfileViewModel()
    @State var showEditProfileView = false
    
    private var currentUser: User? {
        return viewModel.currentUser
    }
    
    init () {
//        debugPrint("DEBUG: Current User Profile View load")
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    ProfileImageHeaderView(user: currentUser)
                    Button(action: {
                        showEditProfileView.toggle()
                    },
                           label: {
                        Text("Edit Profile")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(width: 352, height: 32)
                            .overlay {
                                RoundedRectangle(cornerRadius: 10)
                                    .stroke(Color(.systemGray4), lineWidth: 1.0)
                            }
                            .foregroundColor(.black)
                            .background(.white)
                            .cornerRadius(8)
                    })
                    .sheet(isPresented: $showEditProfileView, content: {
                        if let user = currentUser {
                            EditProfileView(viewModel: EditProfileViewModel(user: user))
                        }
                    })
                    .padding(.bottom)
                    if let user = currentUser {
                        UserContentListView(user: user)
                    }
                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Sign out") {
                        Task {
                            await viewModel.signOutUser()
                        }
                    }
                    .foregroundColor(.black)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    CurrentUserProfileView()
}
