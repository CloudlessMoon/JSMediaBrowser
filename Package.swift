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
        .library(
            name: "JSMediaBrowserCore",
            targets: ["JSMediaBrowserCore"]
        ),
        .library(
            name: "JSMediaBrowserMediaView",
            targets: ["JSMediaBrowserMediaView"]
        ),
        .library(
            name: "JSMediaBrowserMediaZoomView",
            targets: ["JSMediaBrowserMediaView", "JSMediaBrowserMediaZoomView"]
        ),
        .library(
            name: "JSMediaBrowserBusiness",
            targets: [
                "JSMediaBrowserCore",
                "JSMediaBrowserMediaView",
                "JSMediaBrowserMediaZoomView",
                "JSMediaBrowserBusiness"
            ]
        ),
        .library(
            name: "JSMediaBrowserBusinessForSDWebImage",
            targets: [
                "JSMediaBrowserCore",
                "JSMediaBrowserMediaView",
                "JSMediaBrowserMediaZoomView",
                "JSMediaBrowserBusiness",
                "JSMediaBrowserBusinessForSDWebImage"
            ]
        ),
        .library(
            name: "JSMediaBrowserBusinessForSDWebImagePhotos",
            targets: [
                "JSMediaBrowserCore",
                "JSMediaBrowserMediaView",
                "JSMediaBrowserMediaZoomView",
                "JSMediaBrowserBusiness",
                "JSMediaBrowserBusinessForSDWebImage",
                "JSMediaBrowserBusinessForSDWebImagePhotos"
            ]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/CloudlessMoon/JSCoreKit", .upToNextMajor(from: "3.1.0")),
        .package(url: "https://github.com/SDWebImage/SDWebImage", .upToNextMajor(from: "5.21.7")),
        .package(url: "https://github.com/SDWebImage/SDWebImagePhotosPlugin", .upToNextMajor(from: "1.2.1")),
    ],
    targets: [
        .target(
            name: "JSMediaBrowser",
            dependencies: [
                .target(name: "JSMediaBrowserCore"),
                .target(name: "JSMediaBrowserMediaView"),
                .target(name: "JSMediaBrowserMediaZoomView"),
                .target(name: "JSMediaBrowserBusiness"),
                .target(name: "JSMediaBrowserBusinessForSDWebImage"),
                .target(name: "JSMediaBrowserBusinessForSDWebImagePhotos")
            ],
            path: "Sources/JSMediaBrowser"
        ),
        .target(
            name: "JSMediaBrowserCore",
            dependencies: [
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/Core"
        ),
        .target(
            name: "JSMediaBrowserMediaView",
            dependencies: [
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/MediaView/Basis"
        ),
        .target(
            name: "JSMediaBrowserMediaZoomView",
            dependencies: [
                .target(name: "JSMediaBrowserMediaView"),
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/MediaView/ZoomView"
        ),
        .target(
            name: "JSMediaBrowserBusiness",
            dependencies: [
                .target(name: "JSMediaBrowserCore"),
                .target(name: "JSMediaBrowserMediaZoomView"),
                .product(name: "JSCoreKit", package: "JSCoreKit"),
            ],
            path: "Sources/Business",
            exclude: [
                "Photo/SDWebImage",
                "Photo/SDWebImagePhotos"
            ]
        ),
        .target(
            name: "JSMediaBrowserBusinessForSDWebImage",
            dependencies: [
                .target(name: "JSMediaBrowserBusiness"),
                .product(name: "SDWebImage", package: "SDWebImage"),
            ],
            path: "Sources/Business/Photo/SDWebImage"
        ),
        .target(
            name: "JSMediaBrowserBusinessForSDWebImagePhotos",
            dependencies: [
                .target(name: "JSMediaBrowserBusiness"),
                .target(name: "JSMediaBrowserBusinessForSDWebImage"),
                .product(name: "SDWebImage", package: "SDWebImage"),
                .product(name: "SDWebImagePhotosPlugin", package: "SDWebImagePhotosPlugin"),
            ],
            path: "Sources/Business/Photo/SDWebImagePhotos"
        ),
    ],
    swiftLanguageModes: [.v5]
)
