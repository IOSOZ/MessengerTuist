import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "MessengerApp",
    targets: [
        .target(
            name: "MessengerApp",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.MessengerApp",
            deploymentTargets: .iOS(ProjectKeys.deploymentTarget),
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                    "GIDClientID": "883299407319-ae171el4usivtgj9921nb4dscpis3u7t.apps.googleusercontent.com",
                    "CFBundleURLTypes": [
                        [
                            "CFBundleTypeRole": "Editor",
                            "CFBundleURLSchemes": [
                                "com.googleusercontent.apps.883299407319-ae171el4usivtgj9921nb4dscpis3u7t"
                            ]
                        ]
                    ]
                ]
            ),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "DesignSystem", path: "../DesignSystem"),
                .project(target: "Authentication", path: "../Authentication"),
                .external(name: "FirebaseCore"),
                .external(name: "GoogleSignIn")
            ],
            settings: .settings(
                base: [
                    "OTHER_LDFLAGS": ["$(inherited)", "-ObjC"]
                ]
            )
        ),
    ]
)
