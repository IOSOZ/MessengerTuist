//
//  GoogleAuthService.swift
//  Authentication
//
//  Created by Олег Зуев on 20.08.2026.
//

import Foundation
import FirebaseAuth
import GoogleSignIn

// MARK: - GoogleAuthService

final class GoogleAuthService: GoogleAuthServiceProtocol {
    
//    private let presentationContextProvider: PresentationContextProvider
//    
//    init(presentationContextProvider: PresentationContextProvider) {
//        self.presentationContextProvider = presentationContextProvider
//    }
    
    func signIn() async throws -> AuthUser {
        guard let viewController = await getPresentingViewController()
        else {
            throw AuthServiceError.presentationContextNotFound
        }
        
        let result = try await GIDSignIn.sharedInstance.signIn(withPresenting: viewController)
        
        let user = result.user
        
        guard let idToken = user.idToken?.tokenString
        else {
            throw AuthServiceError.missingIDToken
        }
        
        let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: user.accessToken.tokenString)
        
        let authResult = try await Auth.auth().signIn(with: credential)
        
        print(AuthUser(user: authResult.user))
        
        return AuthUser(user: authResult.user)
        
        
        
    }
    
    func handle(url: URL) -> Bool {
        GIDSignIn.sharedInstance.handle(url)
    }
    
    @MainActor
    private func getPresentingViewController() -> UIViewController? {
        guard let scene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first(where: { $0.activationState == .foregroundActive }),
              let viewController = scene.windows
            .first(where: { $0.isKeyWindow })?
                //isKeyWindow окно которое принимает пользовательские события в данный момент
            .rootViewController
        else {
            return nil
        }
        
        return viewController
    }
    
}
