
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/Connect_XCFramework_Debug.zip",
            checksum: "64abf9a5a55eb0c6fef98d674bebe75fd57a35c252324ce9e870795647d02d90"),
        .binaryTarget(
            name: "ConnectCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/ConnectCore_XCFramework_Debug.zip",
            checksum: "e6770475370b211ad877b44d79771f934f80a57d40caaa8130e768152f2da419"),
        .binaryTarget(
            name: "ConnectPush",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/ConnectPush_XCFramework_Debug.zip",
            checksum: "6c9ea6a32ef7b4be9e2111b520eb061e5b478db4941824846b73bfbc674b8f81"),
        .binaryTarget(
            name: "ConnectPushExtensions",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/ConnectPushExtensions_XCFramework_Debug.zip",
            checksum: "120afa22414a31b1c61ae2f2679df25317464a5ddaedfe72837b9f2da53f19cc"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/Tealeaf_XCFramework_Debug.zip",
            checksum: "5dbfeb0678577318e6c2cd95ed7e0204cdc4680ada755c4fea0e4c6035bcc53d"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.18/EOCore_XCFramework_Debug.zip",
            checksum: "9ac48b3afd3945893e73b997b87c92f79dbe002e3032c97423afe4396b300d8b"),
    ]
)
