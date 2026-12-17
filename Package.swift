// swift-tools-version:5.3
import PackageDescription

let CoreVersion = "3.8.0"
let CoreChecksum = "bf6465c29082cc51f65791ea0ac644fc10be26bd38227ffb07c139782bd25692"

// Filled by the release workflow when the first V2 archive is published.
let PoseEstimationV2Version = "3.8.0"
let PoseEstimationV2Checksum = "76c1beea5cdd8fdd097e2bd39dddd0e45752bfaae2911ea5399cde1267e218eb"

let VideoVersion = "2.3.1"
let VideoCheckSum = "9c3878e7a2e443606728314288794be761230722a6df02a84c09d0b44b43d9a6"

let BioMatchVersion = "1.2.0"
let BioMatchCheckSum = "36e12282ea1671d5e9c34e3a3265715020412552335e0fee6782f19f00241178"

let AmaniSpeechVerifierVersion = "1.0.3"
let AmaniSpeechVerifierCheckSum = "7c0a64822d94500074fca009c145c3a995ed14125122144e7c463906c89d234e"

let package = Package(
  name: "AmaniRepo",
  defaultLocalization: "en",
  platforms: [
    .iOS(.v13)
  ],
  products: [
    .library(
      name: "AmaniSDK",
      targets: ["AmaniSDKBundle"]
    ),
    .library(
      name: "AmaniPoseEstimationV2",
      targets: ["AmaniPoseEstimationV2Bundle"]
    ),
    .library(
      name: "AmaniVideoSDK",
      targets: ["AmaniVideoBundle"]
    ),
    .library(
      name: "AmaniBioMatch",
      targets: ["AmaniBioMatchBundle"]
    ),
    .library(
      name: "AmaniSpeechVerifier",
      targets: ["AmaniSpeechVerifierBundle"]
    ),
  ],
  dependencies: [
    .package(
      name: "OpenSSL",
      url: "https://github.com/krzyzanowskim/OpenSSL.git",
      .upToNextMinor(from: "1.1.2300")
    ),
    .package(
      name: "SocketIO",
      url: "https://github.com/socketio/socket.io-client-swift.git",
      .upToNextMinor(from: "16.1.0")
    ),
    .package(
      name: "WebRTC",
      url: "https://github.com/stasel/WebRTC.git",
      .upToNextMinor(from: "127.0.0")
    ),
  ],
  targets: [
    .target(
      name: "AmaniSDKBundle",
      dependencies: [
        "AmaniSDK",
        "OpenSSL"
      ],
      linkerSettings: [
        .linkedFramework("CryptoKit"),
        .linkedFramework("CoreNFC"),
        .linkedFramework("CryptoTokenKit"),
      ]
    ),
    .binaryTarget(
      name: "AmaniSDK",
      url: "https://github.com/AmaniTechnologiesLtd/Public-IOS-SDK/blob/main/Carthage/AmaniSDK/v\(CoreVersion)/AmaniSDK.xcframework.zip?raw=true",
      checksum: "\(CoreChecksum)"
    ),
    .binaryTarget(
      name: "AmaniPoseEstimationV2",
      url: "https://github.com/AMANI-AI-ORG/Public-IOS-SDK/blob/main/Carthage/AmaniPoseEstimationV2/v\(PoseEstimationV2Version)/AmaniPoseEstimationV2.xcframework.zip?raw=true",
      checksum: PoseEstimationV2Checksum
    ),
    .target(
      name: "AmaniPoseEstimationV2Bundle",
      dependencies: [
        "AmaniSDKBundle",
        "AmaniPoseEstimationV2"
      ],
      linkerSettings: [
        .linkedFramework("ARKit")
      ]
    ),
    .binaryTarget(
      name: "AmaniBioMatch",
      url: "https://github.com/AmaniTechnologiesLtd/Public-IOS-SDK/blob/main/Carthage/AmaniBioMatch/v\(BioMatchVersion)/AmaniBioMatch.xcframework.zip?raw=true",
      checksum: "\(BioMatchCheckSum)"
    ),
    .target(
      name: "AmaniBioMatchBundle",
      dependencies: [
        "AmaniBioMatch"
      ]
    ),
    .binaryTarget(
      name: "AmaniVideoSDK",
      url: "https://github.com/AmaniTechnologiesLtd/Public-IOS-SDK/blob/main/Carthage/AmaniVideoSDK/\(VideoVersion)/AmaniVideoSDK.xcframework.zip?raw=true",
      checksum: "\(VideoCheckSum)"
    ),
    .target(
      name: "AmaniVideoBundle",
      dependencies: [
        "AmaniVideoSDK",
        "SocketIO",
        "WebRTC"
      ]
    ),
    .binaryTarget(
      name: "AmaniSpeechVerifier",
      url: "https://github.com/AmaniTechnologiesLtd/Public-IOS-SDK/blob/main/Carthage/AmaniSpeechVerifier/v\(AmaniSpeechVerifierVersion)/AmaniSpeechVerifier.xcframework.zip?raw=true",
      checksum: AmaniSpeechVerifierCheckSum
    ),
    .target(
      name: "AmaniSpeechVerifierBundle",
      dependencies: [
        "AmaniSpeechVerifier"
      ]
    )
  ]
)
