//
//  ImageLoaderView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ImageLoaderView: View {
    var user: User?
    var body: some View {
        if let imageUrl = user?.profileImageUrl {
            AsyncImage(url: URL(string: imageUrl )) { image in
                image.image?
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 40, height: 40)
                        .clipShape(Circle())
            }
        } else {
            Image(systemName: "person.circle.fill")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 40, height: 40)
                .foregroundColor(Color(.systemGray4))
        }
    }
}

#Preview {
    ImageLoaderView(user: User.mockUser)
}
