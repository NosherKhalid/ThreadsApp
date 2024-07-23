//
//  ThreadsTabView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ThreadsTabView: View {
    @State private var selectedTab = 0
    @State private var isCreateThreadViewPresented = false
    @State private var recentSelectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                        .environment(\.symbolVariants, selectedTab == 0 ? .fill  : .none)
                }
                .tag(0)
            ExploreView()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                }
                .tag(1)
           Rectangle()
                .foregroundColor(.clear)
                .tabItem {
                    Image(systemName: "plus")
                }
                .tag(2)
            ActivityView()
                .tabItem {
                    Image(systemName: selectedTab == 3 ? "heart.fill" : "heart")
                        .environment(\.symbolVariants, selectedTab == 3 ? .fill  : .none)
                }
                .tag(3)
            CurrentUserProfileView()
                .tabItem {
                    Image(systemName: selectedTab == 4 ? "person.fill" : "person")
                        .environment(\.symbolVariants, selectedTab == 4 ? .fill : .none)
                }
                .tag(4)
        }
        .onChange(of: selectedTab, { oldValue, _  in
            recentSelectedTab = oldValue
            isCreateThreadViewPresented = selectedTab == 2
        })
        .sheet(isPresented: $isCreateThreadViewPresented,
               onDismiss: { selectedTab = recentSelectedTab },
               content: {
            CreateThreadView()
        })
        .tint(.black)
    }
}

#Preview {
    ThreadsTabView()
}

