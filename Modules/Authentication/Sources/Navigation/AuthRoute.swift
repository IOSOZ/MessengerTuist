//
//  AuthRoute.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import Foundation


enum AuthRoute: Hashable {
    case userInfo(AuthUser)
    case singUp
}
