import ProjectDescription

let project = Project(
    name: "DesignSystem",
    targets: [
        .target(
            name: "DesignSystem",
            destinations: .iOS,
            product: .framework,
            bundleId: "dev.tuist.DesignSystem",
            infoPlist: .extendingDefault(with: ["UIAppFonts" : "Inter.ttf"]),
            sources: ["Sources/**"],
            resources: ["Resources/**"],
            dependencies: []
        ),
    ]
)
