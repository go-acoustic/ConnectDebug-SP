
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.17/Connect_XCFramework_Debug.zip",
            checksum: "9a8996822d0e3d2910d2db67580cec5a757f9cb846b8b45c9699e92db3395b36"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.17/Tealeaf_XCFramework_Debug.zip",
            checksum: "5057f1b52828b79033bebbf6b901a87c47c3d0a1fc5fe9ac56f1645557d60a2d"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.17/EOCore_XCFramework_Debug.zip",
            checksum: "c6d20f3ec28dbadcd53516662bfa51155f9a3582b7e5affed4222faa66f27cad"),
    ]
)
