//
//  UserContentListView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import SwiftUI

struct UserContentListView: View {
    
    @State private var selectedFilter: ProfileThreadFilter = .threads
    private var filterWidth: CGFloat {
        let count = CGFloat( ProfileThreadFilter.allCases.count)
        return UIScreen.main.bounds.width/count - 16
    }
    @Namespace var animation

    var body: some View {
        VStack {
            HStack {
                ForEach(ProfileThreadFilter.allCases) { filter in
                    VStack {
                        Text(filter.title)
                            .font(.subheadline)
                            .fontWeight(selectedFilter == filter ? .semibold : .regular)
                        if selectedFilter == filter {
                            Rectangle()
                                .foregroundColor(.black)
                                .frame(width: filterWidth, height: 1)
                                .matchedGeometryEffect(id: "Filter", in: animation)
                        } else {
                            Rectangle()
                                .foregroundColor(.clear)
                                .frame(width: filterWidth, height: 1)
                        }
                    }
                    .onTapGesture {
                        withAnimation(.smooth) {
                            selectedFilter = filter
                        }
                    }
                }
            }
            LazyVStack(content: {
                ForEach(1...10, id: \.self) { thread in
                    FeedCell()
                }
            })
        }
    }
}

#Preview {
    UserContentListView()
}
