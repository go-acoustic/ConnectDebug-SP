
// swift-tools-version:6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// Copyright (C) 2026 Acoustic, L.P. All rights reserved.
//
// NOTICE: This file contains material that is confidential and proprietary to
// Acoustic, L.P. and/or other developers. No license is granted under any intellectual or
// industrial property rights of Acoustic, L.P. except as may be provided in an agreement with
// Acoustic, L.P. Any unauthorized copying or distribution of content from this file is
// prohibited.

import PackageDescription

print("Using Connect debug version, if you need release version use https://github.com/go-acoustic/Connect-SP")
let package = Package(
    name: "Connect",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        // Every module of the SDK.
        .library(
            name: "Connect",
            targets: ["Connect", "ConnectCore", "ConnectPush", "ConnectPushExtensions", "Tealeaf", "EOCore"]),
        .library(
            name: "ConnectCore",
            targets: ["ConnectCore", "Tealeaf", "EOCore"]),
        .library(
            name: "ConnectPush",
            targets: ["ConnectPush", "ConnectPushExtensions", "ConnectCore", "Tealeaf", "EOCore"]),
        // For notification service and content extensions: Apple frameworks only.
        .library(
            name: "ConnectPushExtensions",
            targets: ["ConnectPushExtensions"]),
        // For plugins of cross-platform frameworks: ConnectCore, plus ConnectPush when the app
        // enables the trait Push of this package.
        .library(
            name: "ConnectWrapper",
            targets: ["ConnectWrapper"]),
    ],
    traits: [
        .trait(name: "Push", description: "Links ConnectPush into the ConnectWrapper product."),
        .default(enabledTraits: []),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ConnectWrapper",
            dependencies: [
                "ConnectCore",
                "Tealeaf",
                "EOCore",
                .target(name: "ConnectPush", condition: .when(traits: ["Push"])),
                .target(name: "ConnectPushExtensions", condition: .when(traits: ["Push"])),
            ]),
        .binaryTarget(
            name: "Connect",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/Connect_XCFramework_Debug.zip",
            checksum: "4c4fa69ea72a216c357ff07a6fd76cd78e7a48b92885e6fb16c67c16d43aeb40"),
        .binaryTarget(
            name: "ConnectCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/ConnectCore_XCFramework_Debug.zip",
            checksum: "54a509f2931572b4a714585f50f3197eb38a477b55277e21ed618457f4b4618b"),
        .binaryTarget(
            name: "ConnectPush",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/ConnectPush_XCFramework_Debug.zip",
            checksum: "17f17b29f18d91c4f6ab0adf96356122742caffc8a5ab06b60b1852c8c0297e6"),
        .binaryTarget(
            name: "ConnectPushExtensions",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/ConnectPushExtensions_XCFramework_Debug.zip",
            checksum: "3be50f5a19dc61eed5f949d7f70c990423ef91d5bfeb33af62162923837b2d4e"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/Tealeaf_XCFramework_Debug.zip",
            checksum: "223dac6bf732b31d9ecbe899f4c2a2f89d54583890ea356f4724e6ed2a75db24"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.20/EOCore_XCFramework_Debug.zip",
            checksum: "e10803b57e9edf95b5a0aefe5b3a836091ef1dd6edbe050321eea04359b3e69f"),
    ]
)
