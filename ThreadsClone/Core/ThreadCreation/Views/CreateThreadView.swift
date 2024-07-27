//
//  CreateThreadView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct CreateThreadView: View {
    
    @State private var threadText = ""
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack  {
            VStack {
                HStack() {
                    ImageLoaderView(user: nil, size: .small)
                    VStack(alignment: .leading, spacing: 4) {
                        Text("charles_leclerc")
                            .fontWeight(.semibold)
                        TextField("Start a thread...", text: $threadText)
                    }
                    .font(.footnote)
                    
                    if !threadText.isEmpty {
                        Button(action: {
                            threadText = ""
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
                        
                    }
                    .opacity(threadText.isEmpty ? 0.5 : 1.0)
                    .disabled(threadText.isEmpty)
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
