// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription

let kustomerChatFramework = Target.binaryTarget(
  name: "KustomerChatSDK",
  url: "https://github.com/kustomer/kustomer-ios/archive/refs/tags/27.0.0.zip",
  checksum: "82bbb7182bfbe2d1ec3e9e9eee7df74bd915d3d5a2da8b29893c527bd6f46df9")

let package = Package(
  name: "kustomer-ios",
  platforms: [
    .iOS(.v15)
  ],
  products: [
    .library(
      name: "kustomer-ios",
      targets: ["KustomerChatSDK", "_KustomerChat"])
  ],
  targets: [
    kustomerChatFramework,
    .target(name: "_KustomerChat", path: "_KustomerChat"),
  ]
)
