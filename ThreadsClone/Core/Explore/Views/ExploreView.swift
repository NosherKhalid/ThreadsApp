//
//  ExploreView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ExploreView: View {
    
    @StateObject var viewModel = ExploreViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(content: {
                    ForEach(viewModel.users) { user in
                        NavigationLink(value: user) {
                            UserCell(user: user)
                            Divider()
                                .padding(.bottom)
                        }
                        
                        // Second way of Navigation using Navigation Link
//                        NavigationLink {
//                            ProfileView(viewModel: ProfileViewModel(user: user))
//                        } label: {
//                            UserCell(user: user)
//                            Divider()
//                                .padding(.bottom)
//                        }
                    }
                })
            }
            .navigationDestination(for: User.self, destination: { user in
                ProfileView(user: user)
            })
            .navigationTitle("Search")
        }
        .searchable(text: $searchText)
    }
}

#Preview {
    ExploreView()
}
