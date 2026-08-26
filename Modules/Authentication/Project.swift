import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Authentication",
    targets: [
        .target(
            name: "Authentication",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.Authentication",
            deploymentTargets: .iOS(ProjectKeys.deploymentTarget),
            buildableFolders: ["Sources", "Resources"],
            dependencies: [.project(target: "DesignSystem", path: "../DesignSystem"),
                           .external(name: "FirebaseAuth"),
                           .external(name: "GoogleSignIn"),
                           .external(name: "FacebookLogin"),
            ]
        )
    ]
)

