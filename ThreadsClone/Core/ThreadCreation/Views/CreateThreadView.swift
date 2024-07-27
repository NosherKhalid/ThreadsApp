//
//  CreateThreadView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct CreateThreadView: View {
    
    @Environment(\.dismiss) var dismiss
    @StateObject var viewModel = CreateThreadViewModel()
    var body: some View {
        NavigationStack  {
            VStack {
                HStack() {
                    ImageLoaderView(user: viewModel.user, size: .small)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(viewModel.user?.userName ?? "")
                            .fontWeight(.semibold)
                        TextField("Start a thread...", text: $viewModel.caption)
                    }
                    .font(.footnote)
                    
                    if !viewModel.caption.isEmpty {
                        Button(action: {
                            viewModel.caption = ""
                        }, label: {
                            Image(systemName: "xmark")
                                .resizable()
                                .frame(width: 12, height: 12)
                                .foregroundColor(.gray)
                        })
                    }
                }
                Spacer()
            }
            .padding()
            .navigationTitle("New Thread")
            .fontWeight(.semibold)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.subheadline)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Post") {
                        Task {
                            try await viewModel.createThread()
                            dismiss()
                        }
                    }
                    .opacity(viewModel.caption.isEmpty ? 0.5 : 1.0)
                    .disabled(viewModel.caption.isEmpty)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                }
            }
            .foregroundColor(.black)
        }
    }
}

#Preview {
    CreateThreadView()
}
