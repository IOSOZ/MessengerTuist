//
//  GoogleAuthServiceProtocol.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation

protocol GoogleAuthServiceProtocol {
    func signIn() async throws -> AuthUser
}
