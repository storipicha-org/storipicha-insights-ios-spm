// swift-tools-version:5.9
// StoriPicha Insights for iOS 0.1.0-alpha.3: Swift Package Manager manifest.
// It contains no credentials. The XCFramework is downloaded from StoriPicha's
// private Cloudsmith repository, authenticated by the customer's entitlement
// token through ~/.netrc (SwiftPM CLI, xcodebuild, Xcode and CI). See README.md.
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
            url: "https://dl.cloudsmith.io/basic/storipicha/insights-sdk/raw/names/storipicha-insights-ios/versions/0.1.0-alpha.3/StoriPichaInsights.xcframework.zip",
            checksum: "3b233607d092f44565ada091e44bc478d38a77846a4ffc18809daadfcda6facf"
        ),
    ]
)
