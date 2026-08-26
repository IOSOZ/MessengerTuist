// swift-tools-version: 6.0
import PackageDescription

#if TUIST
    import struct ProjectDescription.PackageSettings

    let packageSettings = PackageSettings(
        // Customize the product types for specific package product
        // Default is .staticFramework
        // productTypes: ["Alamofire": .framework,]
        
        
        productTypes: [
            "FirebaseCore": .framework,
            "FirebaseAuth": .framework,
            "GoogleSignIn": .framework,
            "AppAuth": .framework,
            "FacebookCore": .framework,
            "FacebookLogin": .framework,
            
            "GULNSData": .framework
                      ]
    )
#endif

let package = Package(
    name: "MessengerApp",
    dependencies: [
        .package(url: "https://github.com/firebase/firebase-ios-sdk",
                 from: "12.18.0"),
        .package(url: "https://github.com/google/GoogleSignIn-iOS", from: "9.2.0"),
        .package(
            url: "https://github.com/facebook/facebook-ios-sdk",
            from: "18.1.0"
        )
    ]
)
