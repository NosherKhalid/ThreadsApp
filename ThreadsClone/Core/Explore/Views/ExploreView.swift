//
//  ExploreView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ExploreView: View {
    
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(content: {
                    ForEach(1...20, id: \.self) { count in
                        UserCell()
                        Divider()
                            .padding(.bottom)
                    }
                })
            }
            .navigationTitle("Search")
        }
        .searchable(text: $searchText)
    }
}

#Preview {
    ExploreView()
}
