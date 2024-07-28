//
//  UserContentListView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/21/24.
//

import SwiftUI

struct UserContentListView: View {
    
    @StateObject var viewModel: UserContentListViewModel
    @State private var selectedFilter: ProfileThreadFilter = .threads
    private var filterWidth: CGFloat {
        let count = CGFloat( ProfileThreadFilter.allCases.count)
        return UIScreen.main.bounds.width/count - 16
    }
    @Namespace var animation
    
    init(user: User){
        self._viewModel = StateObject(wrappedValue: UserContentListViewModel(user: user))
    }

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
                ForEach(viewModel.threads) { thread in
                    FeedCell(thread: thread)
                }
            })
        }
    }
}

#Preview {
    UserContentListView(user: User.mockUser)
}
