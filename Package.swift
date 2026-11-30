// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "Xenia",
  platforms: [.macOS("27.0")],
  targets: [
    .executableTarget(
      name: "Xenia",
      swiftSettings: [
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .strictMemorySafety(),
        .treatAllWarnings(as: .error),
      ]
    )
  ]
)
