//
//  ProgressBarView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

 public struct ProgressBarView: View {
    @Environment(\.theme) private var theme
     
     private let progress: CGFloat
     
     public init(progress: CGFloat) {
         self.progress = min(max(progress, 0), 1)
     }
    
     public var body: some View {
         GeometryReader { proxy in
             ZStack(alignment: .leading) {
                 Capsule()
                     .fill(theme.colors.neutralLight.medium)
                 
                 Capsule()
                     .fill(theme.colors.highlight.darkest)
                     .frame(width: proxy.size.width * progress)
             }
         }
         .frame(height: Size.s8)
         .animation(.easeInOut, value: progress)
    }
}

#Preview {
    @Previewable @State var progress: CGFloat = 0.2

    VStack {
        ProgressBarView(progress: progress)

        Slider(value: $progress, in: 0...1)
    }
    .padding()
}
