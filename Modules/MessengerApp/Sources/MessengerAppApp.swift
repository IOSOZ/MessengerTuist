import SwiftUI
import DesignSystem
import FirebaseCore
import Authentication


@main
struct MessengerAppApp: App {
    
    init() {
        FirebaseApp.configure()
        FontRegister.registerFonts()
    }
    
    
    
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}

