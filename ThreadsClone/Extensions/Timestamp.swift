//
//  Timestamp.swift
//  ThreadsClone
//
//  Created by Nosher Khalid on 7/28/24.
//

import Foundation
import Firebase

extension Timestamp {
    func timestampString() -> String {
        var formatter = DateComponentsFormatter()
        formatter.allowedUnits = [.second, .minute, .hour, .day, .weekday]
        formatter.unitsStyle = .abbreviated
        formatter.maximumUnitCount = 1
        return formatter.string(from: self.dateValue(), to: Date()) ?? ""
    }
}
