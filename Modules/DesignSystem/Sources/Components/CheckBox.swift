//
//  CheckBox.swift
//  DesignSystem
//
//  Created by Олег Зуев on 26.08.2026.
//

import SwiftUI

public struct CheckBox: ToggleStyle {
    
    @Environment(\.theme) private var theme
    
    let size: InteractiveInputSize
    
    public init(size: InteractiveInputSize) {
        self.size = size
    }
    
    public func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack(spacing: 12) {
                
                ZStack {
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .fill(configuration.isOn ? theme.colors.highlight.darkest : .clear)
                    
                    if configuration.isOn {
                        theme.icons.check
                            .resizable()
                            .scaledToFit()
                            .frame(width: size.value / 2, height: size.value / 2)
                            .foregroundStyle(theme.colors.neutralLight.lightest)
                    }
                }
                .frame(width: size.value, height: size.value)
                .overlay(
                    RoundedRectangle(cornerRadius: size.cornerRadius)
                        .stroke(
                            configuration.isOn ? .clear : theme.colors.neutralLight.darkest,
                            lineWidth: 1.5
                        )
                )
                
               
                configuration.label
                    .foregroundStyle(theme.colors.neutralDark.darkest)
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    @Previewable
    @State var togleInput = false
    Toggle(isOn: $togleInput) {
        
    }
    .toggleStyle(CheckBox(size: .m))
}
