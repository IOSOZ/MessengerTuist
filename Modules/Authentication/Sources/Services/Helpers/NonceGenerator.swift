//
//  NonceGenerator.swift
//  Authentication
//
//  Created by Олег Зуев on 26.08.2026.
//

import Foundation
import CryptoKit
import Security


enum NonceGenerator {

    static func generate(length: Int = 32) -> String {
        precondition(length > 0)

        var randomBytes = [UInt8](repeating: 0, count: length)

        let status = SecRandomCopyBytes(
            kSecRandomDefault,
            randomBytes.count,
            &randomBytes
        )

        guard status == errSecSuccess else {
            fatalError(
                "Unable to generate nonce. OSStatus: \(status)"
            )
        }

        let charset = Array(
            "0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._"
        )

        return String(
            randomBytes.map {
                charset[Int($0) % charset.count]
            }
        )
    }

    static func sha256(_ input: String) -> String {
        let inputData = Data(input.utf8)
        let hashedData = SHA256.hash(data: inputData)

        return hashedData
            .map { String(format: "%02x", $0) }
            .joined()
    }
}
