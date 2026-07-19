//
//  SwiftUIView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 27.05.2026.
//

import SwiftUI

public struct AvatarView: View {
    @Environment(\.theme) private var theme
    
    private let size: AvatarSize
    private let image: Image?
    
    public init(size: AvatarSize, image: Image? = nil) {
        self.size = size
        self.image = image
    }
    
    public var body: some View {
        ZStack {
            Rectangle()
                .fill(theme.colors.highlight.lightest)
            
            if let image {
                image
                    .resizable()
                    .scaledToFill()
            } else {
                theme.icons.profile
                    .resizable()
                    .scaledToFit()
                    .frame(width: size.value, height: size.value)
                    .foregroundStyle(theme.colors.highlight.light)
                    .offset(y: size.value * 0.15)
            }
        }
        .frame(width: size.value, height: size.value)
        .clipShape(RoundedRectangle(cornerRadius: size.cornerRadius))
    }
}

#Preview {
    AvatarView(size: .l, image: Image(.testAvatar))
    AvatarView(size: .l)
}
