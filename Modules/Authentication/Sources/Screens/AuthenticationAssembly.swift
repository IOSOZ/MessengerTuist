//
//  AuthenticationAssembly.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import Foundation
import SwiftUI

public final class AuthenticationAssembly {
    let googleAuthService: GoogleAuthService
    let authService: FirebaseAuthService
    let facebookService: FacebookAuthService
    
    public init() {
        self.googleAuthService = GoogleAuthService()
        self.authService = FirebaseAuthService()
        self.facebookService = FacebookAuthService()
    }
    
    @MainActor
    public func makeAuthFlow() -> AuthFlowView {
        let loginViewModel = LoginViewModel(
            authService: authService,
            googleService: googleAuthService,
            facebookService: facebookService
        )
        
        let registerViewModel = RegisterViewModel(
            authService: authService
        )
        
        return AuthFlowView(loginViewModel: loginViewModel, registerViewModel: registerViewModel)
    }
}
