//
//  LoginView.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import SwiftUI
import DesignSystem


public struct LoginView: View {
    @Environment(\.theme) private var theme
    @State private var viewModel: LoginViewModel
    
    let onLoginSuccess: (AuthUser) -> Void
    let onRegister: () -> Void
    
    var textFieldState: TextFieldState {
        viewModel.isInputValid ? .normal : .error
    }
    
    init(viewModel: LoginViewModel, onLoginSuccess: @escaping (AuthUser) -> Void, onRegister: @escaping () -> Void) {
        self.viewModel = viewModel
        self.onLoginSuccess = onLoginSuccess
        self.onRegister = onRegister
    }
    

    public var body: some View {
        VStack {
            AppImageView(image: nil)
                .ignoresSafeArea(edges: .top)
            VStack(alignment: .center, spacing: Spacing.x4) {
                HStack{
                    Text("Welcome!")
                        .font(theme.typography.h1)
                    Spacer()
                }
                VStack(spacing: Spacing.x3) {
                    TextFieldView( placeholder: "Email Address", text: $viewModel.email, state: textFieldState, kind: .regular)
                    TextFieldView( placeholder: "Password", text: $viewModel.password, state: textFieldState, kind: .secure)
                    HStack {
                        Button("Forgot Password?") {
                            
                        }
                        .font(theme.typography.buttonM)
                        .foregroundStyle(theme.colors.highlight.darkest)
                        Spacer()
                    }
                        
                }
                
                VStack(spacing: Spacing.x3) {
                    ButtonView(text: "Login") {
                        Task { await viewModel.login() }
                    }
                    
                    HStack(spacing: Spacing.x1) {
                        Spacer()
                        Text("Not a remember?")
                            .font(theme.typography.bodyS)
                        Button("Register now") {
                            onRegister()
                        }
                        .font(theme.typography.buttonM)
                        Spacer()
                    }
                }
                
                Divider()
                
                VStack(spacing: Spacing.x3) {
                    Text("Or continue with")
                        .font(theme.typography.bodyS)
                        .foregroundStyle(theme.colors.neutralDark.light)
                    
                    HStack(spacing: Spacing.x2_5) {
                        CircleButtonView(
                            icon: theme.icons.google,
                            color: theme.colors.status.errorDarkest,
                            action: {
                                Task { await viewModel.loginWithGoogle() }
                            }
                        )
                        
                        CircleButtonView(
                            icon: theme.icons.apple,
                            color: theme.colors.neutralDark.darkest,
                            action: {
                                
                            }
                        )
                        
                        CircleButtonView(
                            icon: theme.icons.facebook,
                            color: theme.colors.highlight.darkest,
                            action: {
                                Task { await viewModel.loginWithFacebook()} 
                            }
                        )
                    }
                }
                
                
                    
            }
            .padding(.vertical, Spacing.x6)
            .padding(.horizontal, Spacing.x4)

        }
        
        .onChange(of: viewModel.authenticatedUser) { _, user in
            guard let user else { return }
            
            onLoginSuccess(user)
        }
    }
}

//#Preview {
//    LoginView { _ in }
//}
