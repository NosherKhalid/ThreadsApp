//
//  ProfileImageHeaderView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import SwiftUI

struct ProfileImageHeaderView: View {
    var user: User?
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading) {
                    Text(user?.userName ?? "")
                        .font(.title3)
                        .fontWeight(. semibold)
                    Text(user?.fullName ?? "")
                        .font(.footnote)
                        .fontWeight(.medium)
                }
                Spacer()
                ImageLoaderView(user: user, size: .medium)
            }
            VStack(alignment: .leading, spacing: 10) {
                if let bio = user?.bio {
                    Text(bio)
                        .font(.subheadline)
                }
                Text("2 followers")
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
        }
        .padding(.horizontal)
    }
}

#Preview {
    ProfileImageHeaderView(user: User.mockUser)
}
