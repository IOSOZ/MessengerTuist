//
//  WelcomeView.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import SwiftUI
import DesignSystem

struct WelcomeView: View {
    @Environment(\.theme) private var theme
    @StateObject private var viewModel = WelcomeViewModel()
    
    private let onFinished: () -> Void
    
    init(onFinished: @escaping () -> Void) {
        self.onFinished = onFinished
    }
    
    var body: some View {
        
            VStack {
                let currentPage = viewModel.getCurrentPage()
                let image: Image? = currentPage.imageName.map { Image($0, bundle: .module) }
                
                AppImageView(image: image)
                    .ignoresSafeArea(edges: .top)
                
                VStack(alignment: .leading, spacing: Spacing.x5) {
                    
                    VStack(alignment: .leading, spacing: Spacing.x4) {
                        PaginationDotsView(count: viewModel.pages.count, currentIndex: viewModel.currentPageIndex)
                        
                        Text(currentPage.title)
                            .font(theme.typography.h1)
                        
                        
                        Text(currentPage.description)
                            .font(theme.typography.bodyS)
                            .foregroundStyle(theme.colors.neutralDark.light)
                            .fixedSize(horizontal: false, vertical: true)
                        
                    }
                    .padding(.horizontal, Spacing.x2)
                    .padding(.vertical, Spacing.x3)
                    .frame(height: 180, alignment: .topLeading)
                    
                    ButtonView(text: "Next") {
                        nextButtonTapped()
                    }
                    .frame(height: Size.s48)
                }
                .padding(24)
            }
    }

    private func nextButtonTapped() {
        if viewModel.isLastPage {
            onFinished()
        } else {
            withAnimation {
                viewModel.showNextPage()
            }
        }
    }
}

//#Preview {
//    WelcomeView(onFinished: {})
//}
