// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

// AgoraRtmKit and AgoraRtmWrapper (Iris) must be upgraded together. The wrapper
// implements RTM's C++ interfaces, whose struct and vtable layouts change between
// releases, so a mismatched pair links but misbehaves at runtime.
//
// Keep both at the versions of the pods in ../agora_rtm.podspec.
let package = Package(
    name: "agora_rtm",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "agora-rtm", targets: ["agora_rtm"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        // Gets AOSL from AgoraInfra_iOS, the package AgoraRtcEngine_iOS also uses,
        // so an app with both SDKs embeds a single aosl.framework.
        .package(url: "https://github.com/AgoraIO/AgoraRTM_iOS.git", exact: "2.3.1"),
    ],
    targets: [
        .target(
            name: "agora_rtm",
            dependencies: [
                "AgoraRtmWrapper",
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "AgoraRTM", package: "AgoraRTM_iOS"),
            ],
            cSettings: [
                .headerSearchPath("include/agora_rtm")
            ],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        // Same archive and SHA-256 as the AgoraIrisRTM_iOS 2.3.1 podspec in
        // https://download.agora.io/cocoapods/.
        .binaryTarget(
            name: "AgoraRtmWrapper",
            url: "https://download.agora.io/sdk/release/AgoraIrisRTM_iOS-2.3.1.zip",
            checksum: "65e1cca70ea07c8e70a2fa5e3e462b4b59e10f105398adba3f2389cacc611b7b"
        ),
    ]
)
