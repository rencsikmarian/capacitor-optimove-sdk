// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorOptimoveSdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "CapacitorOptimoveSdk",
            targets: ["OptimoveSDKPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor-swift-pm.git", from: "8.0.0"),
        .package(url: "https://github.com/optimove-tech/Optimove-SDK-iOS", from: "6.8.0")
    ],
    targets: [
        .target(
            name: "OptimoveSDKPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor-swift-pm"),
                .product(name: "Cordova", package: "capacitor-swift-pm"),
                .product(name: "OptimoveSDK", package: "Optimove-SDK-iOS")
            ],
            path: "ios/Sources/OptimoveSDKPlugin"),
        .testTarget(
            name: "OptimoveSDKPluginTests",
            dependencies: ["OptimoveSDKPlugin"],
            path: "ios/Tests/OptimoveSDKPluginTests")
    ]
)
