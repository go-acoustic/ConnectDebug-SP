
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.5/Connect_XCFramework_Debug.zip",
            checksum: "c6f494784ae5fa198d12e2a356f642fdf141a65bb74bd0ace3d3fad7062ab5b5"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.5/Tealeaf_XCFramework_Debug.zip",
            checksum: "b418fc015caea4463c5d0540e098dc24fbb5095b6b9c3a9a5d6c3ac64890315d"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.5/EOCore_XCFramework_Debug.zip",
            checksum: "6d9121e53f53b21b1a659159bb47dbc19388a388cc12138c3b98b22762f63d25"),
    ]
)
