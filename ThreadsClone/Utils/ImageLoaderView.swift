//
//  ImageLoaderView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI
import Kingfisher

struct ImageLoaderView: View {
    var user: User?
    var size: ProfileImageSize
    var body: some View {
        if let imageUrl = user?.profileImageUrl {
            KFImage(URL(string: imageUrl))
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size.dimension, height: size.dimension)
                .clipShape(Circle())
        } else {
            Image(systemName: "person.circle.fill")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size.dimension, height: size.dimension)
                .foregroundColor(Color(.systemGray4))
        }
    }
}

#Preview {
    ImageLoaderView(user: User.mockUser, size: .large)
}


enum ProfileImageSize {
    case xxsmall
    case xSmall
    case small
    case medium
    case large
    case xlarge
    
    var dimension: CGFloat {
        switch self {
        case .xxsmall:
            28
        case .xSmall:
            32
        case .small:
            40
        case .medium:
            48
        case .large:
            64
        case .xlarge:
            80
        }
    }
}
