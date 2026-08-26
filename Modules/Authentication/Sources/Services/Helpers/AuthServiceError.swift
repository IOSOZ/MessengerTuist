//
//  AuthServiceErorr.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation

enum AuthServiceError: Error {
    case presentationContextNotFound
    case userNotFound
    case missingIDToken
    case loginCancelled
}
