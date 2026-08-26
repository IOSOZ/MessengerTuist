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
    
    init(loginViewModel: LoginViewModel) {
        self.loginViewModel = loginViewModel
    }
    
    public var body: some View {
        NavigationStack(path: $path) {
            LoginView(viewModel: loginViewModel) { user in
                path.append(AuthRoute.userInfo(user))
            }
            .navigationDestination(for: AuthRoute.self) { route in
                switch route {
                case .userInfo(let user):
                    UserInfoView(user: user)
                }
            }
        }
        
    }
}

