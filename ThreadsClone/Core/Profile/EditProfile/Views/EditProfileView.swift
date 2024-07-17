//
//  EditProfileView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/16/24.
//

import SwiftUI

struct EditProfileView: View {
    
    @State private var link: String = ""
    @State private var bio: String = ""
    @State private var isProfilePrivate = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(.systemGroupedBackground)
                    .edgesIgnoringSafeArea([.horizontal, .bottom])
                VStack {
                    // Profile Name
                    VStack {
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Name")
                                    .fontWeight(.semibold)
                                Text("Charles Leclerc")
                            }
                            Spacer()
                            ImageLoaderView()
                        }
                    }
                    Divider()
                    
                    //Bio
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Bio")
                                .fontWeight(.semibold)
                            TextField("Enter your bio", text: $bio)
                                .textFieldStyle(.automatic)
                        }
                        Spacer()
                    }
                    Divider()
                    
                    //link
                    VStack(alignment: .leading) {
                        Text("Link")
                            .fontWeight(.semibold)
                        TextField("Add link...", text: $link)
                            .textFieldStyle(.automatic)
                    }
                    Divider()
                    
                    // Private Profile
                    Toggle("Private Profile", isOn: $isProfilePrivate)
                }
                .font(.footnote)
                .padding()
                .background(.white)
                .cornerRadius(10)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.systemGray4), lineWidth: 1.0)
                }
                .padding()
            }
            .navigationTitle("Edit Profile").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text("Cancel")
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Text("Done")
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

#Preview {
    EditProfileView()
}
