//
//  FeedView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//-

import SwiftUI

struct FeedView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(content: {
                    ForEach(1...10, id: \.self) { count in
                        FeedCell()
                    }
                })
            }
            .refreshable {
                debugPrint("DEBUG: Refresh Threads")
            }
            .navigationTitle("Threads")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(content: {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        //TODO: -
                    }, label: {
                        Image(systemName: "arrow.counterclockwise")
                            .foregroundStyle(Color.black)
                    })
                }
            })
        }
    }
}

#Preview {
    FeedView()
}
