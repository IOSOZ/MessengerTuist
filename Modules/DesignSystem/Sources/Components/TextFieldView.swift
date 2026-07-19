//
//  TextFieldView.swift
//  DesignSystem
//
//  Created by Олег Зуев on 02.07.2026.
//

import SwiftUI

public enum TextFieldState {
    case normal
    case error
    case unavailable
}

public enum TextFieldKind {
    case regular
    case secure
}


public struct TextFieldView: View {
    @Environment(\.theme) private var theme
    
    private let title: String?
    private let placeholder: String
    private let kind: TextFieldKind
    
    private let state: Binding<TextFieldState>
    private let text: Binding<String>
    
    @State private var isSecureTextVisible = false
    @FocusState private var isFocused: Bool
    
    public init(
        title: String? = nil,
        placeholder: String,
        text: Binding<String>,
        state: Binding<TextFieldState>,
        kind: TextFieldKind = .regular
    ) {
        self.title = title
        self.placeholder = placeholder
        self.text = text
        self.state = state
        self.kind = kind
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.x2) {
            if let title {
                Text(title)
                    .font(theme.typography.h5)
                    .foregroundStyle(titleColor)
            }
            HStack {
                if kind == .secure && !isSecureTextVisible {
                    SecureField(placeholder, text: text)
                        .focused($isFocused)
                        .font(theme.typography.bodyM)

                } else {
                    TextField(placeholder, text: text)
                        .focused($isFocused)
                        .font(theme.typography.bodyM)
                        .foregroundStyle(textColor)
                }
                
                if kind == .secure {
                    Button {
                        isSecureTextVisible.toggle()
                    } label: {
                        (isSecureTextVisible ? theme.icons.eyeInvisible : theme.icons.eyeVisible)
                            .resizable()
                            .foregroundStyle(theme.colors.neutralDark.lightest)
                            .frame(width: Size.s16, height: Size.s16)
                    }

                }
            }
            .padding(.horizontal, Spacing.x3)
            .padding(.vertical, Spacing.x3)
            .frame(height: Size.s48)
            .background(backgroundColor)
            .overlay(
                RoundedRectangle(cornerRadius: Size.s12)
                    .stroke(borderColor, lineWidth: 1.5)
            )
            .clipShape(RoundedRectangle(cornerRadius: Size.s12))
        }
        .disabled(state.wrappedValue == .unavailable)
    }
    
    // MARK: - Private Properties
    private var borderColor: Color {
        switch state.wrappedValue {
        case .normal:
            if isFocused {
                return theme.colors.highlight.darkest
            } else {
                return theme.colors.neutralDark.lightest
            }
        case .error:
            return theme.colors.status.errorMedium
        case .unavailable:
            return theme.colors.neutralLight.lightest
        }
    }
    
    private var backgroundColor: Color {
        state.wrappedValue == .unavailable ? theme.colors.neutralLight.light : .white
    }
    
    private var titleColor: Color {
        state.wrappedValue == .unavailable ? theme.colors.neutralDark.lightest : theme.colors.neutralDark.dark
    }
    
    private var textColor: Color {
        state.wrappedValue == .unavailable ? theme.colors.neutralDark.lightest : theme.colors.neutralDark.darkest
    }
}

#Preview {
    @Previewable @Environment(\.theme)  var theme
    @Previewable @State var state: TextFieldState = .normal
    @Previewable @State var text = "text"
    ZStack {
        Color.gray
        TextFieldView(
            title: "Title",
            placeholder: "Placeholder",
            text: $text,
            state: $state,
            kind: .secure,
        )
        .frame(width: 350)
        .onChange(of: text) { oldValue, newValue in
            if newValue == "111" {
                state = .error
            } else if newValue == "1234" {
                state = .unavailable
            }
        }
    }
}
