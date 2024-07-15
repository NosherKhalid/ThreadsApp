//
//  UserCell.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/15/24.
//

import SwiftUI

struct UserCell: View {
    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 8) {
                ImageLoaderView()
                HStack {
                    VStack(alignment: .leading, spacing: 0) {
                        Text("Username")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Text("Thread Content")
                            .font(.footnote)
                            .fontWeight(.regular)
                            .multilineTextAlignment(.leading)
                    }
                    Spacer()
                    Text("Follow")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .frame(width: 100,  height: 32)
                        .overlay {
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(.systemGray4), lineWidth: 1.0)
                        }
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    UserCell()
}
