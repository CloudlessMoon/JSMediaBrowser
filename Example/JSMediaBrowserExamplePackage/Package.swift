// swift-tools-version:6.4
import PackageDescription

// 示例工程的壳包：把 Example 直接 import 的依赖收拢成一个静态产品，target 只链接它。
let package = Package(
    name: "JSMediaBrowserExamplePackage",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17)
    ],
    products: [
        .library(name: "JSMediaBrowserExampleDeps", type: .static, targets: ["Default", "Debug"])
    ],
    dependencies: [
        .package(path: "../.."),
        .package(url: "https://github.com/CloudlessMoon/JSCoreKit", .upToNextMinor(from: "2.2.1")),
        .package(url: "https://github.com/SDWebImage/SDWebImage", .upToNextMinor(from: "5.21.7")),
        .package(url: "https://github.com/SnapKit/SnapKit", .upToNextMinor(from: "5.7.1")),
        .package(url: "https://github.com/devxoul/Then", .upToNextMinor(from: "3.0.0")),
        .package(url: "https://qdtfs.ruanmei.com/tfs/ruanmei-git/CocoapodsSpecs/_git/RM_QMUIKit", .upToNextMinor(from: "5.0.10003")),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", .upToNextMinor(from: "0.65.1")),
        .package(url: "https://github.com/LookInsideApp/LookInside-Release.git", .upToNextMinor(from: "1.2.0"))
    ],
    targets: [
        .target(
            name: "Default",
            dependencies: [
                .product(name: "JSMediaBrowser", package: "JSMediaBrowser"),
                .product(name: "JSCoreKit", package: "JSCoreKit"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                .product(name: "SnapKit", package: "SnapKit"),
                .product(name: "Then", package: "Then"),
                .product(name: "QMUIKit", package: "RM_QMUIKit")
            ]
        ),
        .target(
            name: "Debug",
            dependencies: [
                .product(name: "LookInsideServer", package: "LookInside-Release")
            ],
            plugins: [
                .plugin(name: "SwiftLintBuildToolPlugin", package: "SwiftLintPlugins")
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
