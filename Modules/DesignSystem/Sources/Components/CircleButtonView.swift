//
//  CircleButtonView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

struct CircleButtonView: View {
    @Environment(\.theme) private var theme
    
    private let icon: Image
    private let color: Color
    private let action: () -> Void
    
    public init(
        icon: Image,
        color: Color,
        action: @escaping () -> Void
    ) {
        self.icon = icon
        self.color = color
        self.action = action
    }
    
    public var body: some View {
        Button(action: action) {
            icon
                .resizable()
                .scaledToFit()
                .foregroundStyle(theme.colors.neutralLight.lightest)
                .frame(width: Size.s12, height: Size.s12)
                
        }
        .frame(width: 40, height: 40)
        .background(color)
        .clipShape(Circle())
    }
}

#Preview {
    @Previewable @Environment(\.theme) var theme
    CircleButtonView(icon: theme.icons.google, color: theme.colors.status.errorDarkest, action: {})
        
}
