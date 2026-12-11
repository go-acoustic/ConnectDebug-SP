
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.11/Connect_XCFramework_Debug.zip",
            checksum: "34eb98a4e1d35b5c258bc6ffde38b2f39b9f221043bfa636a07aea17dbf9d1d9"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.11/Tealeaf_XCFramework_Debug.zip",
            checksum: "d18425f6da90f658a93fe5a612f5155023a66cfd952ead132ed73b97d377e652"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.11/EOCore_XCFramework_Debug.zip",
            checksum: "58415f720fd0a92ba425f2a1678e994a5119ce1c63e260f8745a9e056fafd6dc"),
    ]
)
