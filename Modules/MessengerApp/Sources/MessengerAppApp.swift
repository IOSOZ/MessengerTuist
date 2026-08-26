import SwiftUI
import DesignSystem
import FirebaseCore
import FacebookCore
import Authentication


@main
struct MessengerAppApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self)
    private var appDelegate
    
    private let authAssembly: AuthenticationAssembly
    
    init() {
        FirebaseApp.configure()
        FontRegister.registerFonts()
        authAssembly = AuthenticationAssembly()
    }
    
    var body: some Scene {
        WindowGroup {
            authAssembly
                .makeAuthFlow()
        }
    }
}
