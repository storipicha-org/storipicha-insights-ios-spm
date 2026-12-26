# StoriPicha Insights for iOS (Swift Package Manager)

This repository holds only the Swift Package Manager manifest for the
StoriPicha Insights iOS SDK. The SDK itself is a binary XCFramework hosted in
StoriPicha's private GitLab package registry; SwiftPM downloads it at build time
and verifies it against the checksum in `Package.swift`.

- Product: `StoriPichaInsights` (one Swift module: playback telemetry for
  AVPlayer, including StoriPicha's network performance instrumentation, which
  registers itself; no extra setup call)
- Minimum iOS: 15.0
- Architectures: arm64 (devices), arm64 simulator

## Authentication

Downloads require the read-only deploy token StoriPicha issued to you (its
username and token). Never put the token in `Package.swift`, your project files
or your app.

Add this entry to `~/.netrc` on every machine that resolves packages
(developer Macs and CI), and restrict the file to your user (`chmod 600 ~/.netrc`):

```
machine gitlab.com login <your deploy token username> password <your deploy token>
```

The same entry is used by the SwiftPM command line, `xcodebuild` and Xcode.
It applies to every HTTPS request those tools make to `gitlab.com`, so keep a
single StoriPicha entry for that host.
On CI, write the file from a secret variable before resolving packages:

```
printf 'machine gitlab.com login %s password %s\n' "$STORIPICHA_DEPLOY_TOKEN_USERNAME" "$STORIPICHA_DEPLOY_TOKEN" > ~/.netrc
chmod 600 ~/.netrc
```

For `xcodebuild`, pass `-packageAuthorizationProvider netrc` if your setup
does not use netrc by default. Without valid credentials the download fails
with HTTP 401.

## Adding the package

Xcode: File > Add Package Dependencies, enter https://github.com/storipicha-org/storipicha-insights-ios-spm.git and
choose the exact version `0.1.0-alpha.4`.

`Package.swift`:

```swift
.package(url: "https://github.com/storipicha-org/storipicha-insights-ios-spm.git", exact: "0.1.0-alpha.4"),
// in your target:
.product(name: "StoriPichaInsights", package: "storipicha-insights-ios-spm"),
```

The framework is dynamic: Xcode embeds and signs it with your app.

## Usage

```swift
import AVFoundation
import StoriPichaInsights

let sdk = StoriPichaInsightsSdk.companion.create(configuration: InsightsConfiguration(
    environmentId: "<environment id>",
    apiKey: "<ingestion key>",
    telemetryEnabled: true,
    application: ApplicationInfo(id: Bundle.main.bundleIdentifier ?? "", version: "1.0", build: nil),
    ingestionEndpointUrl: "<StoriPicha ingestion endpoint (HTTPS)>"
))

let tracking = sdk.startTracking(
    player: player,
    info: PlaybackSessionInfo(
        player: PlayerInfo(name: "AVPlayer", version: nil),
        content: ContentInfo(id: "<content id>", type: .movie, streamType: .vod, durationMs: nil, title: nil)
    ),
    playerCreated: true
)

// When playback ends or the user leaves:
tracking.close(reason: .userExit)
```

Your StoriPicha contact provides the environment id, ingestion key and endpoint.

## Without network access to GitLab from Xcode

Download the same zip with your token (`curl --netrc -LO <binary URL from
Package.swift>`), check its SHA-256 against `Package.swift`, and reference it
from a local package with `.binaryTarget(name: "StoriPichaInsights", path:
"StoriPichaInsights.xcframework.zip")`.

## Upgrading from 0.1.0-alpha.3

Version 0.1.0-alpha.3 downloads its binary from StoriPicha's former Cloudsmith
repository. That tag is unchanged, but the download is currently refused by
that provider, so it cannot be resolved. Move to `0.1.0-alpha.4` (or later)
and replace the `dl.cloudsmith.io` entry in `~/.netrc` with the `gitlab.com`
entry above. The Swift API used in Usage is unchanged.

## Versions

See [CHANGELOG.md](CHANGELOG.md). Each version is an immutable git tag whose
`Package.swift` points at exactly one published binary and checksum.
