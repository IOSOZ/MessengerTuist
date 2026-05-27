import ProjectDescription

let project = Project(
    name: "MessengerApp",
    targets: [
        .target(
            name: "MessengerApp",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.MessengerApp",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ]
                ]
            ),
            buildableFolders: [
                "MessengerApp/Sources",
                "MessengerApp/Resources",
            ],
            dependencies: [.target(name: "DesignSystem")]
        ),
        .target(
            name: "DesignSystem",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.DesignSystem",
            infoPlist: .extendingDefault(with: ["UIAppFonts" : "Inter.ttf"]),
            sources: ["Modules/DesignSystem/Sources/**"],
            resources: ["Modules/DesignSystem/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "MessengerAppTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.MessengerAppTests",
            infoPlist: .default,
            buildableFolders: [
                "MessengerApp/Tests"
            ],
            dependencies: [.target(name: "MessengerApp")]
        ),
    ]
)
