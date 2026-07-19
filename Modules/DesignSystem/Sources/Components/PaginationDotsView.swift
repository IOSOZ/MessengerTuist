//
//  PaginationDotsView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

public struct PaginationDotsView: View {
    @Environment(\.theme) private var theme
    
    private let count: Int
    private let currentIndex: Int
    
    public init( count: Int, currentIndex: Int) {
        self.count = count
        self.currentIndex = currentIndex
    }
    
    public var body: some View {
        HStack(spacing: Spacing.x2) {
            ForEach(0..<count, id: \.self) { index in
                Circle()
                    .fill(
                        index == currentIndex ?
                        theme.colors.highlight.darkest :
                        theme.colors.neutralDark.darkest.opacity(0.1)
                    )
                    .frame(width: Size.s8, height: Size.s8)
                    .animation(.easeInOut(duration: 0.2), value: currentIndex)
            }
        }
    }
}

#Preview {
    PaginationDotsView(count: 4, currentIndex: 0)
}
