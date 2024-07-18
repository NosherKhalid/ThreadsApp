//
//  ContentView.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/11/24.
//

import SwiftUI

struct   ContentView: View {
    
    @StateObject var viewModel = ContentViewModel()
    
    var body: some View {
        Group {
            if viewModel.userSession != nil {
                ThreadsTabView()
            } else {
                LoginView()
            }
        }
    }
}

#Preview {
    ContentView()
}
