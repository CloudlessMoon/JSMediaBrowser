// swift-tools-version:6.4

import PackageDescription

let package = Package(
    name: "JSMediaBrowser",
    platforms: [
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(
            name: "JSMediaBrowser",
            targets: ["JSMediaBrowser"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/JSCoreKit", .upToNextMinor(from: "2.2.1")),
        .package(url: "https://github.com/SDWebImage/SDWebImage", .upToNextMinor(from: "5.21.7")),
        .package(url: "https://github.com/SDWebImage/SDWebImagePhotosPlugin", .upToNextMinor(from: "1.2.1")),
    ],
    targets: [
        .target(
            name: "JSMediaBrowser",
            dependencies: [
                .product(name: "JSCoreKit", package: "JSCoreKit"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                .product(name: "SDWebImagePhotosPlugin", package: "SDWebImagePhotosPlugin"),
            ],
            path: "Sources"
        ),
    ],
    swiftLanguageModes: [.v5]
)
