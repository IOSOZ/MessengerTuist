//
//  SwiftUIView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 27.05.2026.
//

import SwiftUI

public struct Avatar: View {
    private let size: CGFloat
    private let image: Image?
    
    public init(size: CGFloat, image: Image? = nil) {
        self.size = size
        self.image = image
    }
    
    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.4)
                .fill(ColorTokens.Highlight.lightest)
            
            if let image {
                image
                    .resizable()
                    .scaledToFill()
            } else {
                
                IconTokens.profile
                    .resizable()
                    .scaledToFit()
                    .frame(width: size)
                    .offset(y: size * 0.12)
                    .foregroundStyle(ColorTokens.Highlight.light)
            }
                
        }
        .frame(width: size, height: size)
        .clipShape(RoundedRectangle(cornerRadius: size * 0.4))
    }
}

#Preview {
    Avatar(size: 160, image: Image(.testAvatar))
    Avatar(size: 160)
}
