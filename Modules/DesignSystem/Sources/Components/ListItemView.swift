//
//  ListItemView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

public struct ListItemView<LeftView: View, RightView: View>: View {
    @Environment(\.theme) var theme
    
    private let tittle: String
    private let description: String
    private let leftView: LeftView
    private let rightView: RightView
    
    public init(
        tittle: String,
        description: String,
        @ViewBuilder leftView: () -> LeftView,
        @ViewBuilder rightView: () -> RightView
    ) {
        self.tittle = tittle
        self.description = description
        self.leftView = leftView()
        self.rightView = rightView()
    }
    
    public var body: some View {
        HStack(alignment: .center , spacing: Spacing.x3) {
            HStack(alignment: .center, spacing: Spacing.x3) {
                leftView
                    
                
                
                VStack(alignment: .leading, spacing: Spacing.x1) {
                    Text(tittle)
                        .font(theme.typography.bodyM)
                    
                    if !description.isEmpty {
                        Text(description)
                            .font(theme.typography.bodyS)
                            .foregroundStyle(theme.colors.neutralDark.light)
                    }
                    
                }
                .frame(alignment: .center)
            }
            Spacer()
            rightView
        }
        .padding(Spacing.x3)
    }
    
}

public extension ListItemView
where LeftView == EmptyView, RightView == EmptyView {
    init(
        title: String,
        description: String
    ) {
        self.init(
            tittle: title,
            description: description,
            leftView: {
                EmptyView()
            },
            rightView: {
                EmptyView()
            }
        )
    }
}

public extension ListItemView where LeftView == EmptyView {
    init(
        title: String,
        description: String,
        @ViewBuilder rightView: () -> RightView
    ) {
        self.init(
            tittle: title,
            description: description,
            leftView: {
                EmptyView()
            },
            rightView: rightView
        )
    }
}

public extension ListItemView where RightView == EmptyView {
    init(
        title: String,
        description: String,
        @ViewBuilder leftView: () -> LeftView
    ) {
        self.init(
            tittle: title,
            description: description,
            leftView: leftView,
            rightView: {
                EmptyView()
            }
        )
    }
}

#Preview {
    @Previewable @Environment(\.theme) var theme
    
    ZStack {
        Color.gray
        ListItemView(tittle: "Title", description: "Description. Lorem ipsum dolor sit amet consectetur adipiscing elit, sed do еще немного текста для проверки але але ") {
            AvatarView(size: .s)
        } rightView: {
            theme.icons.categories
                .resizable()
                .frame(width: 20, height: 20)
        }
        .frame(width: 400, height: 90)
    }
   
    


}
