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
                    
                    "FacebookAppID": "2303556863729655",
                    "FacebookClientToken": "03e49c025c9417cc68e6e743ca0b228a",
                    "FacebookDisplayName": "MessengerApp",
                    
                    "GIDClientID": "883299407319-ae171el4usivtgj9921nb4dscpis3u7t.apps.googleusercontent.com",
                    
                    "CFBundleURLTypes": [
                        [
                            "CFBundleTypeRole": "Editor",
                            "CFBundleURLSchemes": [
                                "com.googleusercontent.apps.883299407319-ae171el4usivtgj9921nb4dscpis3u7t"
                            ]
                        ],
                        [
                            "CFBundleTypeRole": "Editor",
                            "CFBundleURLSchemes": [
                                "fb2303556863729655"
                            ]
                        ]
                    ],
                    
                    "LSApplicationQueriesSchemes": [
                        "fbapi",
                        "fb-messenger-share-api"
                    ]
                ]
            ),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [
                .project(target: "DesignSystem", path: "../DesignSystem"),
                .project(target: "Authentication", path: "../Authentication"),
                .external(name: "FirebaseCore"),
                .external(name: "FacebookCore"),
                            ],
            settings: .settings(
                base: [
                    "OTHER_LDFLAGS": ["$(inherited)", "-ObjC"]
                ]
            )
        ),
    ]
)
