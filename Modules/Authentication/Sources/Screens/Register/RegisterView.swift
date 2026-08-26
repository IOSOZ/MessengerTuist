//
//  RegisterView.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import SwiftUI
import DesignSystem


struct RegisterView: View {
    
    @Environment(\.theme) private var theme
    @State private var viewModel: RegisterViewModel
    
    let onRegisterSuccess: (AuthUser) -> Void
    
    var textFieldState: TextFieldState {
        viewModel.isInputValid ? .normal : .error
    }
    
    init(viewModel: RegisterViewModel, onRegisterSuccess: @escaping (AuthUser) -> Void) {
        self.viewModel = viewModel
        self.onRegisterSuccess = onRegisterSuccess
    }
    
    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: Spacing.x4) {
                    VStack(alignment: .leading, spacing: Spacing.x2) {
                        Text("Sign up")
                            .font(theme.typography.h3)
                            .foregroundStyle(theme.colors.neutralDark.darkest)
                        Text("Create an account to get started ")
                            .font(theme.typography.bodyS)
                            .foregroundStyle(theme.colors.neutralDark.light)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack(alignment: .leading, spacing: Spacing.x3) {
                        TextFieldView(title: "Name", placeholder: "Dmitryi", text: $viewModel.name, state: .normal, kind: .regular)
                        TextFieldView(title: "Email Addres", placeholder: "dima@email.com", text: $viewModel.email, state: .normal, kind: .regular)
                        TextFieldView(title: "Password", placeholder: "Create a password", text: $viewModel.password, state: .normal, kind: .secure)
                        TextFieldView( placeholder: "Confirm a password", text: $viewModel.confirmPassword, state: .normal, kind: .secure)
                    }
                    
                    Toggle(isOn: $viewModel.chekPrivacyPolicy) {
                        Text("I've read and agree with the [Terms and Conditions](https://fightclub.fandom.com/wiki/Rules) and the [Privacy Policy](https://example.com).")
                            .font(theme.typography.bodyM)
                    }
                    .toggleStyle(CheckBox(size: .m))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Spacer()
                    ButtonView(text: "Sign Up") {
                        Task { await viewModel.singUp() }
                    }
                }
                .padding(.horizontal, Spacing.x4)
                .padding(.top, Spacing.x3)
                
                .frame(minHeight: geometry.size.height)
            }
            .onChange(of: viewModel.authenticatedUser) { _, user in
                guard let user else { return }
                
                onRegisterSuccess(user)
            }
        }
    }
}

#Preview {
    RegisterView(viewModel: RegisterViewModel(authService: FirebaseAuthService()), onRegisterSuccess: {_ in })
}
