//
//  WelcomeViewModel.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import Foundation
import SwiftUI

final class WelcomeViewModel: ObservableObject {
    @Published var currentPageIndex = 0
    
    let pages: [WelcomeSlide] = [
            WelcomeSlide(
                imageName: nil,
                title: "Create a prototype in just a few minutes",
                description: "Enjoy these pre-made components and worry only about creating the best product ever."
            ),
            WelcomeSlide(
                imageName: nil,
                title: "Stay in touch",
                description: "Chat with friends and share moments that matter."
            ),
            WelcomeSlide(
                imageName: nil,
                title: "Find your community",
                description: "Choose your interests and meet people like you."
            )
        ]
    
    var isLastPage: Bool {
        currentPageIndex == pages.count - 1
    }
    
    func showNextPage() {
        guard !isLastPage else {
            return
        }
        currentPageIndex += 1
    }
    
    func getCurrentPage() -> WelcomeSlide {
        pages[currentPageIndex]
    }
}
