//
//  AppleServiceProtocol.swift
//  Authentication
//
//  Created by Олег Зуев on 26.08.2026.
//

import Foundation

protocol AppleServiceProtocol {
    func signIn() async throws -> AuthUser
}
