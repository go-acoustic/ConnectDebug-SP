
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
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.6/Connect_XCFramework_Debug.zip",
            checksum: "c76557be801643d2929ed5dc95f3d721acf56d90cf7d8bb9b8e319b058db975e"),
        .binaryTarget(
            name: "Tealeaf",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.6/Tealeaf_XCFramework_Debug.zip",
            checksum: "fd3dbbf838b1b19c977174370931d0b0cf5ed8b806669c226de2160c44c823e4"),
        .binaryTarget(
            name: "EOCore",
            url: "https://github.com/go-acoustic/Connect/releases/download/2.3.6/EOCore_XCFramework_Debug.zip",
            checksum: "be284c07df129086f82e46d5eaaaccfc08a049f56ab9b09b56f8ef23a00d1f26"),
    ]
)
