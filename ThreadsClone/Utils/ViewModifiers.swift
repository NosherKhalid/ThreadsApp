//
//  ViewModifiers.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/11/24.
//

import Foundation
import SwiftUI

struct ThreadsTextFieldModifier: ViewModifier  {
    func body(content: Content) -> some View {
        content
            .padding(12)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding(.horizontal)
    }
}
