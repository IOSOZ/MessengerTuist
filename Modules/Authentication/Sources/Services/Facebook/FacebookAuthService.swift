//
//  FacebookAuthService.swift
//  Authentication
//
//  Created by Олег Зуев on 24.08.2026.
//

import Foundation
import FirebaseAuth
import FacebookLogin
import FacebookCore

// MARK: - FacebookAuthService

final class FacebookAuthService: FacebookAuthServiceProtocol {
    
    func signIn() async throws -> AuthUser {
        guard let viewController = await getPresentingViewController() else {
            throw AuthServiceError.presentationContextNotFound
        }

        let rawNonce = NonceGenerator.generate()

        let hashedNonce = NonceGenerator.sha256(rawNonce)

        let configuration = LoginConfiguration(
            permissions: [.publicProfile],
            tracking: .limited,
            nonce: hashedNonce
        )

        let loginManager = LoginManager()

        try await withCheckedThrowingContinuation {
            (continuation: CheckedContinuation<Void, Error>) in

            loginManager.logIn(
                viewController: viewController,
                configuration: configuration
            ) { result in
                switch result {
                case .success:
                    continuation.resume()

                case .cancelled:
                    continuation.resume(
                        throwing: AuthServiceError.loginCancelled
                    )

                case .failed(let error):
                    continuation.resume(throwing: error)
                }
            }
        }

        guard let idToken = AuthenticationToken.current?.tokenString else {
            throw AuthServiceError.missingIDToken
        }

        let credential = OAuthProvider.credential(
            providerID: .facebook,
            idToken: idToken,
            rawNonce: rawNonce
        )

        let authResult = try await Auth.auth().signIn(
            with: credential
        )

        return AuthUser(user: authResult.user)
    }

    // MARK: - Presentation

    @MainActor
    private func getPresentingViewController() -> UIViewController? {
        guard let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }),
              let viewController = scene.windows
            .first(where: { $0.isKeyWindow })?
            .rootViewController
        else {
            return nil
        }

        return viewController
    }
}



