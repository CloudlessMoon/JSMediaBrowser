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
        .package(url: "https://github.com/CloudlessMoon/JSCoreKit", .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/SDWebImage/SDWebImage", .upToNextMajor(from: "5.0.0")),
        .package(url: "https://github.com/SnapKit/SnapKit", .upToNextMajor(from: "5.0.0")),
        .package(url: "https://github.com/devxoul/Then", .upToNextMajor(from: "3.0.0")),
        .package(url: "https://qdtfs.ruanmei.com/tfs/ruanmei-git/CocoapodsSpecs/_git/RM_QMUIKit", .upToNextMajor(from: "5.0.0")),
        .package(url: "https://github.com/SimplyDanny/SwiftLintPlugins", .upToNextMinor(from: "0.65.1")),
        .package(url: "https://github.com/LookInsideApp/LookInside-Release.git", .upToNextMajor(from: "1.0.0"))
    ],
    targets: [
        .target(
            name: "Default",
            dependencies: [
                .product(name: "JSMediaBrowser", package: "JSMediaBrowser"),
                .product(name: "JSMediaBrowserBusinessForSDWebImage", package: "JSMediaBrowser"),
                .product(name: "JSMediaBrowserBusinessForSDWebImagePhotos", package: "JSMediaBrowser"),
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
