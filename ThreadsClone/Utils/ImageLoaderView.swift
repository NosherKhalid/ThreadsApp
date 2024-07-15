//
//  ImageLoaderView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ImageLoaderView: View {
    var body: some View {
        AsyncImage(url: URL(string: Constants.randomImage)) { image in
            image.image?
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 40, height: 40)
                .clipShape(Circle())
        }
    }
}

#Preview {
    ImageLoaderView()
}
