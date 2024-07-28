//
//  FeedView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//-

import SwiftUI

struct FeedView: View {
    @StateObject var viewModel = FeedViewModel()
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(content: {
                    ForEach(viewModel.threads) { thread in
                        FeedCell(thread: thread)
                    }
                })
            }
            .refreshable {
                Task {
                    try await viewModel.fetchThreads()
                }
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
