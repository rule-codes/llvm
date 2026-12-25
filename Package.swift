// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "llvm-publications",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "LLVM", targets: ["LLVM"]),
        .library(name: "LLVM Triple", targets: ["LLVM Triple"]),
    ],
    targets: [
        .target(name: "LLVM"),
        .target(name: "LLVM Triple", dependencies: [.target(name: "LLVM")]),
        .testTarget(name: "LLVM Triple Tests", dependencies: [.target(name: "LLVM Triple")]),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
