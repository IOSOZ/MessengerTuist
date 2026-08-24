//
//  GoogleAuthServiceProtocol.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation

protocol GoogleAuthServiceProtocol: AuthURLHandling {
    func signIn() async throws -> AuthUser
}
