// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorStreamCall",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorStreamCall",
            targets: ["StreamCallPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/GetStream/stream-video-swift.git", from: "1.53.0")
    ],
    targets: [
        .target(
            name: "StreamCallPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "StreamVideo", package: "stream-video-swift"),
                .product(name: "StreamVideoSwiftUI", package: "stream-video-swift")
            ],
            path: "ios/Sources/StreamCallPlugin"),
        .testTarget(
            name: "StreamCallPluginTests",
            dependencies: ["StreamCallPlugin"],
            path: "ios/Tests/StreamCallPluginTests")
    ]
)
