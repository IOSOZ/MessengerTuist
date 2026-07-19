//
//  ButtonView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

public struct ButtonView: View {
    @Environment(\.theme) private var theme
    
    private let tittle: String?
    private let action: () -> Void
    private let leftIcon: Image?
    private let rightIcon: Image?
    
    
    public init(
        text: String? = nil,
        action: @escaping () -> Void,
        leftIcon: Image? = nil,
        rightIcon: Image? = nil
    ) {
        self.tittle = text
        self.action = action
        self.leftIcon = leftIcon
        self.rightIcon = rightIcon
    }
    
    public var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.x2) {
                if let leftIcon { iconView(leftIcon) }
                
                if let tittle {
                    Text(tittle)
                        .foregroundStyle(theme.colors.neutralLight.lightest)
                        .font(theme.typography.buttonM)
                }
                
                if let rightIcon { iconView(rightIcon) }
            }
            .frame(maxWidth: .infinity)
            .padding(.horizontal, Size.s16)
            
        }
        .frame(height: Size.s48)
        .background(theme.colors.highlight.darkest)
        .cornerRadius(Size.s12)
        .contentShape(Rectangle())
    }
    
    // MARK: - Helpers
    private func iconView(_ image: Image) -> some View {
        image
            .resizable()
            .foregroundStyle(theme.colors.neutralLight.lightest)
            .frame(width: Size.s12, height: Size.s12)
    }
}

#Preview {
    @Previewable @Environment(\.theme) var theme
    ButtonView(action: {}, leftIcon: theme.icons.google)
        .frame(width: 300, height: 0)
}
