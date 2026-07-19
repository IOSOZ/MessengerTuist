//
//  InterestsViewModel.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import Foundation
import CoreGraphics

final class InterestsViewModel: ObservableObject {
   
    @Published private(set) var selectedIndexes: Set<Int> = []
    
    let interests: [Interest] = Interest.getInterest()
    
    var progress: CGFloat {
        guard !interests.isEmpty else { return 0 }
        return CGFloat(selectedIndexes.count) / CGFloat(interests.count)
    }
    
    var selectedCount: Int {
        selectedIndexes.count
    }
    
    var selectedInterests: [Interest] {
        interests.filter { selectedIndexes.contains($0.id)}
    }
    
    func toggleSelection(id: Int) {
        guard interests.contains(where: { $0.id == id }) else { return }
        if selectedIndexes.contains(id) {
            selectedIndexes.remove(id)
        } else {
            selectedIndexes.insert(id)
        }
    }
    
    func showNextModule() {
        
    }
}
