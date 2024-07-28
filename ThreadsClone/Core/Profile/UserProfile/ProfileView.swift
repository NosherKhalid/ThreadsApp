//
//  ProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ProfileView: View {
    
    var user: User
    @State private var selectedFilter: ProfileThreadFilter = .threads
    private var filterWidth: CGFloat {
        let count = CGFloat( ProfileThreadFilter.allCases.count)
        return UIScreen.main.bounds.width/count - 16
    }
    
    @Namespace var animation
    
    var body: some View {
        ScrollView {
            VStack {
                ProfileImageHeaderView(user: user)
                Button(action: {},
                       label: {
                    Text("Follow")
                        .font(.headline)
                        .fontWeight(.semibold)
                        .frame(width: 352, height: 32)
                        .foregroundColor(.white)
                        .background(.black)
                        .cornerRadius(8)
                })
                .padding(.bottom)

                // User Content
                UserContentListView(user: user)
                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProfileView( user: User.mockUser)
}
