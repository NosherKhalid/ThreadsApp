//
//  FeedCell.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI
import Firebase

struct FeedCell: View {
    var thread: Thread
    var body: some View {
        VStack {
            HStack(alignment: .top, spacing: 8) {
                ImageLoaderView(user: thread.user, size: .small)
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Text(thread.user?.userName ?? "")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .lineLimit(1)
                        Spacer()
                        Text(thread.timeStamp.timestampString())
                            .font(.caption2)
                        Button(action: {
                            
                        }, label: {
                            Image(systemName: "ellipsis")
                        })
                        .foregroundStyle(Color.gray)
                    }
                    Text(thread.caption)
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
        FeedCell(thread: Thread(ownerUid: UUID().uuidString, caption: "Thread 1", timeStamp: Timestamp(), likes: 0))
//        FeedCell()
//        FeedCell()
//        FeedCell()
    }
}
