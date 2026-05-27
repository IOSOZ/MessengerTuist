import SwiftUI
import DesignSystem

@main
struct MessengerAppApp: App {
    init() {
            FontRegister.registerFonts()
        }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
