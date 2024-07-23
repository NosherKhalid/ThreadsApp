//
//  CurrentUserProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import SwiftUI

struct CurrentUserProfileView: View {
    
    @StateObject var viewModel = CurrentUserProfileViewModel()
    
    private var currentUser: User? {
        return viewModel.currentUser
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    ProfileImageHeaderView(user: currentUser)
                    Button(action: {},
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
                    .padding(.bottom)
                    // User Content
                    UserContentListView()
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
