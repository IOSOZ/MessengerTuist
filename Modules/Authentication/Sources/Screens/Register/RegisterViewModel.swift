//
//  RegisterViewModel.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class RegisterViewModel {
    
    var email = ""
    var password = ""
    var confirmPassword = ""
    var name = ""
    var chekPrivacyPolicy = false
    var authenticatedUser: AuthUser?
    
    // MARK: - UIState
    var isLoading = false
    var errorMessage: String?
    var isSuccess = false
    
    // MARK: - Validation
    var isInputValid: Bool {
        !email.isEmpty && password.count >= 6
    }
    
    // MARK: - Dependences
    private let authService: AuthServiceProtocol
    
    init(authService: AuthServiceProtocol) {
        self.authService = authService
    }
    
    func singUp() async {
        isSuccess = false
        errorMessage = nil
        isLoading = true
        
        
        defer {
            isLoading = false
        }
        
        do {
            let user = try await authService.signUp(
                email: email,
                password: password,
                name: name
            )
            
            authenticatedUser = user
            isSuccess = true
            
        } catch {
            errorMessage = error.localizedDescription
        }
        
    }
}
