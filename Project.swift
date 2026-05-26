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
            dependencies: [.project(target: "DesignSystem", path: ".")]
        ),
        .target(
            name: "DesignSystem",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.DesignSystem",
            infoPlist: .default,
            sources: ["Modules/DesignSystem/Sources/**"],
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
