import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "Onboarding",
    targets: [
        .target(
            name: "Onboarding",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.Onboarding",
            deploymentTargets: .iOS(ProjectKeys.deploymentTarget),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [.project(target: "DesignSystem", path: "../DesignSystem")]
        )
    ]
)
