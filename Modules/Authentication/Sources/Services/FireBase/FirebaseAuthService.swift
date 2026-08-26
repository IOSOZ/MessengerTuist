//
//  FirebaseAuthService.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation
import FirebaseAuth


// MARK: - FirebaseAuthService
final class FirebaseAuthService: AuthServiceProtocol {
    func signUp(email: String, password: String, name: String) async throws -> AuthUser {
        let result = try await Auth.auth().createUser(withEmail: email, password: password)
        
        let user = result.user
        
        let changeRequest = user.createProfileChangeRequest()
        changeRequest.displayName = name
        
        try await changeRequest.commitChanges()
    
        return try await signIn(email: email, password: password)
    }
    
    func signIn(email: String, password: String) async throws -> AuthUser {
        
        let result = try await Auth.auth().signIn(withEmail: email, password: password)
        
        return AuthUser(user: result.user)
    }
    
    func signOut() throws {
        try Auth.auth().signOut()
    }
    
    var currentUser: AuthUser? {
        guard let user = Auth.auth().currentUser else {
            return nil
        }
        
        let authUser = AuthUser(user: user)
        return authUser
    }
}


