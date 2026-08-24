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
    
    // MARK: - Init
    init(authService: AuthServiceProtocol = FirebaseAuthService(), googleService: GoogleAuthServiceProtocol = GoogleAuthService()) {
        self.authService = authService
        self.googleService = googleService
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
            
            isSuccess = true
            print(user)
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
            
            isSuccess = true
            print(user)
        } catch {
            errorMessage = error.localizedDescription
        }

    }
    
}
