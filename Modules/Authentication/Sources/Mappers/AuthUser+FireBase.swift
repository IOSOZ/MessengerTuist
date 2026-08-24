//
//  AuthUser+FireBase.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation
import FirebaseAuth

// MARK: - AuthUser+FireBaseExt
extension AuthUser {
    init(user: User) {
        self.init(
            id: user.uid,
            email: user.email,
            name: user.displayName
        )
    }
}
