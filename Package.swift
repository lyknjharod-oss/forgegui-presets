// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ForgeguiPresets",
    products: [
        .library(name: "ForgeguiPresets", targets: ["ForgeguiPresets"]),
    ],
    targets: [
        .target(name: "ForgeguiPresets"),
    ]
)
