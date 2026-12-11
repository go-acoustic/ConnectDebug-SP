
// swift-tools-version:5.9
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
        .library(
            name: "Connect",
            targets: ["Connect", "Tealeaf", "EOCore"]),
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "Connect",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.13/Connect_XCFramework_Debug.zip",
            checksum: "6eda7c72c33bec0b7cc75dc48b8f23e1a562b86c20f74b43e1e9308af5947b1c"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.13/Tealeaf_XCFramework_Debug.zip",
            checksum: "e4c61ef9c1ac7847222b5bc034581b08c5574800ad8228e8d9043db9dd2f308e"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.13/EOCore_XCFramework_Debug.zip",
            checksum: "ebe336dbdefc543782675dc7c30778a3203d56a0286aec1ff6b0a473b7d2f99a"),
    ]
)
