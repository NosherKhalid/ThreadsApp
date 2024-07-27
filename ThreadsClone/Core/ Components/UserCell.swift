//
//  UserCell.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/15/24.
//

import SwiftUI

struct UserCell: View {
    var user: User
    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 8) {
                ImageLoaderView(user: user, size: .small)
                HStack {
                    VStack(alignment: .leading) {
                        Text(user.userName)
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Text(user.fullName)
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
                        .onTapGesture {
                            debugPrint("DEBUG: Follow button pressed")
                        }
                }
                .foregroundColor(.black)
            }
            .padding(.horizontal)
        }
    }
}

struct UserCell_Previews: PreviewProvider {
    static var previews: some View {
        UserCell(user: User.mockUser)
    }
}
