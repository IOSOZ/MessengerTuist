//
//  AuthURLHandling.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation

public protocol AuthURLHandling {
    func handle(url: URL) -> Bool
}
