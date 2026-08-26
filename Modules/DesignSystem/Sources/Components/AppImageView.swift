//
//  AppImage.swift
//  DesignSystem
//
//  Created by Олег Зуев on 01.07.2026.
//

import SwiftUI

public struct AppImageView: View {
    @Environment(\.theme) private var theme
    
    private let image: Image?
    
    public init(image: Image?) {
        self.image = image
    }
    
    public var body: some View {
        GeometryReader { proxy in
            ZStack {
                if let image {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: proxy.size.width, height: proxy.size.height)
                        .clipped()
                } else {
                    Rectangle()
                        .fill(theme.colors.highlight.lightest)
                    theme.icons.image
                        .resizable()
                        .foregroundStyle(theme.colors.highlight.light)
                        .frame(width: Size.s32, height: Size.s32)
                }
            }
        }
    }
}
//
//#Preview {
//    VStack(spacing: 24) {
//        AppImageView(image: Image(.testAvatar))
//        
//        AppImageView(image: nil)
//           
//    }
//    .padding()
//}
