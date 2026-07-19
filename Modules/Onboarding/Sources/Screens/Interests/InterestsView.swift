//
//  InterestsView.swift
//  Onboarding
//
//  Created by Олег Зуев on 17.07.2026.
//

import SwiftUI
import DesignSystem

struct InterestsView: View {
    @Environment(\.theme) private var theme
    @StateObject private var viewModel = InterestsViewModel()
    
    private let onFinished: () -> Void
    
    init(onFinished: @escaping () -> Void) {
        self.onFinished = onFinished
    }
    
    var body: some View {
        VStack(spacing: Spacing.x6) {
            ProgressBarView(progress: viewModel.progress)
            
            VStack(alignment: .leading, spacing: Spacing.x3) {
                Text("Personalise your experience")
                    .font(theme.typography.h1)
                    .lineLimit(2)
                
                Text("Choose your interests.")
                    .font(theme.typography.bodyM)
                    .foregroundStyle(theme.colors.neutralDark.light)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            VStack(spacing: Spacing.x2) {
                ForEach(viewModel.interests) { interest in
                    
                    let isSelected = viewModel.selectedIndexes.contains(interest.id)
                    
                    Button {
                        viewModel.toggleSelection(id: interest.id)
                    } label: {
                        ListItemView(
                            title: interest.name,
                            description: "",
                            rightView: {
                                if isSelected {
                                    theme.icons.check
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: Size.s12, height: Size.s12)
                                        .foregroundStyle(theme.colors.highlight.darkest)
                                }
                            }
                        )
                        .frame(maxWidth: .infinity)
                        .frame(height: Size.s52)
                        .contentShape(Rectangle())
                        .background {
                            RoundedRectangle(cornerRadius: Size.s16)
                                .fill(
                                    isSelected
                                    ? theme.colors.highlight.lightest
                                    : Color.clear
                                )
                        }
                        .overlay {
                            RoundedRectangle(cornerRadius: Size.s16)
                                .stroke(
                                    theme.colors.neutralLight.medium,
                                    lineWidth: isSelected ? 0 : 1
                                )
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(Spacing.x4)
        
        ButtonView(text: "Next") {
            onFinished()
        }
        .padding(Spacing.x4)
    }
}

#Preview {
    InterestsView(onFinished: {})
}
