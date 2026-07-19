//
//  OnboardingView.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import SwiftUI

enum OnboardingRoute: Hashable {
    case interests
}

struct OnboardingView: View {
    @State private var path: [OnboardingRoute] = []
    
    private let onFinished: () -> Void
    
    init(onFinished: @escaping () -> Void) {
        self.onFinished = onFinished
    }
    
    var body: some View {
        NavigationStack(path: $path) {
            WelcomeView {
                path.append(.interests)
            }
            .navigationDestination(for: OnboardingRoute.self) { route in
                destination(for: route)
            }
            
        }
    }
    @ViewBuilder
    private func destination(for route: OnboardingRoute) -> some View {
        switch route {
        case .interests:
            InterestsView(onFinished: onFinished)
                .navigationBarBackButtonHidden()
        }
    }
    
}

#Preview {
    OnboardingView(onFinished: {})
}
