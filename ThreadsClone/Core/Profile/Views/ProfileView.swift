//
//  ProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/13/24.
//

import SwiftUI

struct ProfileView: View {
    
    @StateObject var viewModel = ProfileViewModel()
    @State private var selectedFilter: ProfileThreadFilter = .threads
    private var filterWidth: CGFloat {
        let count = CGFloat( ProfileThreadFilter.allCases.count)
        return UIScreen.main.bounds.width/count - 16
    }
    @Namespace var animation
    
    private var currentUser: User? {
        return viewModel.currentUser
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack {
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(currentUser?.fullName ?? "")
                                    .font(.title3)
                                    .fontWeight(. semibold)
                                Text(currentUser?.userName ?? "")
                                    .font(.footnote)
                                    .fontWeight(.medium)
                            }
                            Spacer()
                            ImageLoaderView()
                        }
                        VStack(alignment: .leading, spacing: 10) {
                            if let bio = currentUser?.bio {
                                Text(bio)
                                    .font(.subheadline)
                            }
                            Text("2 followers")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                    }
                    .padding(.horizontal)
                    Button(action: {},
                           label: {
                        Text("Follow")
                            .font(.headline)
                            .fontWeight(.semibold)
                            .frame(width: 352, height: 32)
                            .foregroundColor(.white)
                            .background(.black)
                            .cornerRadius(8)
                    })
                    .padding(.bottom)
                    // Uer Content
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
                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Sign out") {
                        Task {
                            await viewModel.signOutUser()
                        }
                    }
                    .foregroundColor(.black)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
