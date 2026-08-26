//
//  LoginViewModel.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    
    
    var email = ""
    var password = ""
    var authenticatedUser: AuthUser?
    
    // MARK: - UISate
    var isLoading = false
    var errorMessage: String?
    var isSuccess = false

    
    // MARK: - Validation
    var isInputValid: Bool {
        !email.isEmpty && password.count >= 6
    }
    
    // MARK: - Dependences
    private let authService: AuthServiceProtocol
    private let googleService: GoogleAuthServiceProtocol
    private let facebookService: FacebookAuthService
    
    // MARK: - Init
    init(
        authService: AuthServiceProtocol,
        googleService: GoogleAuthServiceProtocol,
        facebookService: FacebookAuthService
    ) {
        self.authService = authService
        self.googleService = googleService
        self.facebookService = facebookService
    }
    
    
    
    func login() async {
        guard isInputValid else { return }
        
        errorMessage = nil
        isLoading = true
        
        defer {
            isLoading = false
        }
       
        do {
            let user = try await authService.signIn(
                email: email,
                password: password
            )
            
            authenticatedUser = user
            isSuccess = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
    func loginWithGoogle() async {
        isSuccess = false
        errorMessage = nil
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            let user = try await googleService.signIn()
            
            authenticatedUser = user
            isSuccess = true
            
        } catch {
            errorMessage = error.localizedDescription
        }

    }
    
    func loginWithFacebook() async {
        isSuccess = false
        errorMessage = nil
        isLoading = true
        
        defer {
            isLoading = false
        }
        
        do {
            let user = try await facebookService.signIn()
            
            authenticatedUser = user
            isSuccess = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }
    
}
