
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/Connect_XCFramework_Debug.zip",
            checksum: "2cad633ac9b9c06d963c8d5f0f15552c6509ad0765af583a0d0144bd04413412"),
        .binaryTarget(
            name: "ConnectCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/ConnectCore_XCFramework_Debug.zip",
            checksum: "78046e3c2998cc0308b4b826a65f01738084c6006126b87c9f3c1f10fda1a1ee"),
        .binaryTarget(
            name: "ConnectPush",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/ConnectPush_XCFramework_Debug.zip",
            checksum: "2bdd93c2eba4ca26f3250ca6aba5a9181b6096d4462dc3783b2025ecb1302e5e"),
        .binaryTarget(
            name: "ConnectPushExtensions",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/ConnectPushExtensions_XCFramework_Debug.zip",
            checksum: "16a0d1a126ed8aa8bbb9381addcdf5d0f7a6c9a7a07058b58cb8b14678d03144"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/Tealeaf_XCFramework_Debug.zip",
            checksum: "04dbb05da047ad5b90065735e0ef3960e126dffef2a60388145fdc0dd0109399"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.19/EOCore_XCFramework_Debug.zip",
            checksum: "1f5a06651ced65be6e0bc98503ec23187d132dbf62f206c28d7ce26da82973d8"),
    ]
)
