//
//  AuthServiceProtocol.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation

protocol AuthServiceProtocol {
    func signUp(email: String, password: String, name: String) async throws -> AuthUser
    func signIn(email: String, password: String) async throws -> AuthUser
    func signOut() throws
    var currentUser: AuthUser? { get }
}
