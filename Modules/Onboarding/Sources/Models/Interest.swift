//
//  Interest.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import Foundation

struct Interest: Identifiable {
    let id: Int
    let name: String
    
    static func getInterest() -> [Interest] {
        let names = ["User Interface",
                     "User Experience",
                     "User Research",
                     "UX Writing",
                     "User Testing",
                     "Service Design",
                     "Strategy",
                     "Design Systems"]
        
        return names.enumerated().map { Interest(id: $0, name: $1)}
    }
}

let interests: [String] = [
    "User Interface",
    "User Experience",
    "User Research",
    "UX Writing",
    "User Testing",
    "Service Design",
    "Strategy",
    "Design Systems"
]
