// swift-tools-version: 6.0
// PurlCore: Purl's Word Tangle game rules and content. No UI, no Apple-only frameworks, so it builds
// and tests on Linux and macOS. The SwiftUI app (ios/, owned by Alfred) imports this package.
import PackageDescription

let package = Package(
    name: "PurlCore",
    defaultLocalization: "en",
    platforms: [.iOS(.v18), .macOS(.v14)],
    products: [
        .library(name: "PurlCore", targets: ["PurlCore"]),
        .library(name: "PurlUI", targets: ["PurlUI"]),   // SwiftUI screens; the app hosts PurlRootView
    ],
    targets: [
        .target(name: "PurlCore", resources: [.copy("Resources")],
                swiftSettings: [.swiftLanguageMode(.v5)]),
        .target(name: "PurlUI", dependencies: ["PurlCore"], resources: [.process("Resources")], swiftSettings: [.swiftLanguageMode(.v5)]),
        .testTarget(name: "PurlUITests", dependencies: ["PurlUI", "PurlCore"], swiftSettings: [.swiftLanguageMode(.v5)]),
        .testTarget(name: "PurlCoreTests", dependencies: ["PurlCore"], resources: [.copy("Fixtures")],
                    swiftSettings: [.swiftLanguageMode(.v5)]),
    ]
)
