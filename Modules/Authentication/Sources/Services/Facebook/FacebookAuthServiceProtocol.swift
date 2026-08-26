//
//  FacebookAuthServiceProtocol.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import Foundation

protocol FacebookAuthServiceProtocol {
    func signIn() async throws -> AuthUser
}
