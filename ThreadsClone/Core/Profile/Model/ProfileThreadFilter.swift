//
//  ProfileThreadFilter.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/16/24.
//

enum ProfileThreadFilter: Int, CaseIterable, Identifiable {
    case threads
    case replies
    
    var id: Int {
        return self.rawValue
    }
    
    var title: String {
        switch self {
        case .threads: return "Threads"
        case .replies: return "Replies"
        }
    }
}
