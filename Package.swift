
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.8/Connect_XCFramework_Debug.zip",
            checksum: "554b17cca41e7d234c2d8860d5cae56a72c245b648c7b8f27ae4ff7de7d846ac"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.8/Tealeaf_XCFramework_Debug.zip",
            checksum: "0ae4ad5e2fb0340fcfbd65be82254d800ca991a993d6f0c11a178e6612c41f9f"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.8/EOCore_XCFramework_Debug.zip",
            checksum: "1a2005780e604260c8ef0450ff0a0b4a46d3c66406ca21216a0f54825e2a8e77"),
    ]
)
