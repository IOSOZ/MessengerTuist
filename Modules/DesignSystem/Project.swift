import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "DesignSystem",
    targets: [
        .target(
            name: "DesignSystem",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.DesignSystem",
            deploymentTargets: .iOS(ProjectKeys.deploymentTarget),
            infoPlist: .extendingDefault(with: ["UIAppFonts" : "Inter.ttf"]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: []
        ),
    ]
)
