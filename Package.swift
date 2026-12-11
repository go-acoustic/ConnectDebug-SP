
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.14/Connect_XCFramework_Debug.zip",
            checksum: "f87f2e1ca5a24605e3a24f7cf200ee7cc37782f7e3752ceebcded3228f7c9235"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.14/Tealeaf_XCFramework_Debug.zip",
            checksum: "1f48b8215ace4b113b8f706a7a4aa9bec4b5216729a0db98b5bff17d10143dec"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.14/EOCore_XCFramework_Debug.zip",
            checksum: "78b8bec53ebd9e2d2227acd2a9f3cfc3f13fc632e6b48ca9d9cfe000271ebe8c"),
    ]
)
