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
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [.project(target: "DesignSystem", path: "../DesignSystem")]
        ),
    ]
)
