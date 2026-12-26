// swift-tools-version:5.9
// StoriPicha Insights for iOS 0.1.0-alpha.4: Swift Package Manager manifest.
// It contains no credentials. The XCFramework is downloaded from StoriPicha's
// private GitLab package registry, authenticated by the customer's read-only
// deploy token through ~/.netrc (SwiftPM CLI, xcodebuild, Xcode and CI). See README.md.
import PackageDescription

let package = Package(
    name: "StoriPichaInsights",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "StoriPichaInsights", targets: ["StoriPichaInsights"]),
    ],
    targets: [
        .binaryTarget(
            name: "StoriPichaInsights",
            url: "https://gitlab.com/api/v4/projects/90772014/packages/generic/storipicha-insights-ios/0.1.0-alpha.4/StoriPichaInsights.xcframework.zip",
            checksum: "1ea6bfee6a01003c6afd830e2ee36fc871a9ef397b1b8324d0c1417b2cdeea15"
        ),
    ]
)
