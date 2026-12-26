# Changelog

## 0.1.0-alpha.4 (2026-12-26)

- Binary: `StoriPichaInsights.xcframework.zip`, SHA-256
  `1ea6bfee6a01003c6afd830e2ee36fc871a9ef397b1b8324d0c1417b2cdeea15`, now
  hosted in StoriPicha's GitLab package registry (authentication: a read-only
  deploy token in `~/.netrc` for `gitlab.com`, see README).
- Native SDK 0.1.0-alpha.8 with StoriPicha Pro: player registration,
  credential replacement, installation-wide deletion of buffered telemetry
  (`deleteAllBufferedTelemetry`), telemetry protocol 1.0.0-alpha.6.
- iOS 15.0 or later; arm64 devices and arm64 simulators.
- Replaces 0.1.0-alpha.3, whose binary download is no longer available.

## 0.1.0-alpha.3 (2026-12-12)

First Swift Package Manager release of StoriPicha Insights for iOS.

- Binary: `StoriPichaInsights.xcframework.zip`, SHA-256
  `3b233607d092f44565ada091e44bc478d38a77846a4ffc18809daadfcda6facf`
- Telemetry protocol 1.0.0-alpha.3: playback lifecycle, buffering, seeks
  (with how each seek was observed), errors, connectivity and per-attempt
  network performance summaries.
- iOS 15.0 or later; arm64 devices and arm64 simulators.
- Alpha release for development and integration testing.
