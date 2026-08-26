//
//  AuthFlowView.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import SwiftUI

public struct AuthFlowView: View {
    @State private var path = NavigationPath()
    
    private let loginViewModel: LoginViewModel
    private let registerViewModel: RegisterViewModel
    
    init(loginViewModel: LoginViewModel, registerViewModel: RegisterViewModel) {
        self.loginViewModel = loginViewModel
        self.registerViewModel = registerViewModel
    }
    
    public var body: some View {
        NavigationStack(path: $path) {
            LoginView(viewModel: loginViewModel, onLoginSuccess: { user in
                path.append(AuthRoute.userInfo(user))
            }, onRegister: {
                path.append(AuthRoute.singUp)
            })
            .navigationDestination(for: AuthRoute.self) { route in
                switch route {
                case .userInfo(let user):
                    UserInfoView(user: user)
                case .singUp:
                    RegisterView(viewModel: registerViewModel) { user in
                        path.append(AuthRoute.userInfo(user))
                    }
                }
            }
        }
        
    }
}



