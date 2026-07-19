import ProjectDescription

let project = Project(
    name: "Onboarding",
    targets: [
        .target(
            name: "Onboarding",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.Onboarding",
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: [.project(target: "DesignSystem", path: "../DesignSystem")]
        )
    ]
)
