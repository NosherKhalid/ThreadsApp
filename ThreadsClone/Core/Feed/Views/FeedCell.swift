//
//  FeedCell.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct FeedCell: View {
    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 8) {
                ImageLoaderView(user: nil, size: .small)
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Text("Username")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Spacer()
                        Text("10m")
                            .font(.caption2)
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "ellipsis")
                        })
                        .foregroundStyle(Color.gray)
                    }
                    Text("Thread Content")
                        .font(.footnote)
                        .fontWeight(.regular)
                        .multilineTextAlignment(.leading)
                    HStack(spacing: 16) {
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "heart")
                        })
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "bubble.right")
                        })
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "arrow.rectanglepath")
                        })
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "paperplane")
                        })
                    }
                    .padding(.top, 8)
                    .foregroundStyle(Color.black)
                }
            }
            .padding(.bottom, 10)
            Divider()
        }
        .padding()

    }
}

#Preview {
    ScrollView {
        FeedCell()
        FeedCell()
        FeedCell()
        FeedCell()
    }
}
