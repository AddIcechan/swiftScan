# Repository Guidelines

## Project Structure & Module Organization

- `Source/` contains the reusable scanner: AVFoundation capture, permissions, scan styling, and animations. CocoaPods distributes `Source/*.swift`.
- `swiftScan/` contains the UIKit demo, storyboards, localized strings, `Assets.xcassets`, and scan graphics in `CodeScan.bundle/`.
- `swiftScan.xcodeproj/` defines the demo app target. `SwiftScanner/` contains framework metadata; its checked-in shared scheme references a target absent from the project.
- `ScreenShots/` holds documentation images. Installation instructions live in `README.md` and `README-Chinese.md`; package metadata lives in `swiftScan.podspec`.

## Build, Test, and Development Commands

Run commands from the repository root:

```sh
open swiftScan.xcodeproj
xcodebuild -project swiftScan.xcodeproj -target swiftScan \
  -configuration Debug -sdk iphonesimulator CODE_SIGNING_ALLOWED=NO build
pod lib lint swiftScan.podspec
```

Use Xcode to select the `swiftScan` app and run the demo. The build command compiles the simulator app; CocoaPods lint checks package integration when packaging changes warrant it. Legacy iOS 8 settings may require toolchain adjustments with newer Xcode versions. Avoid unrelated compatibility migrations.

## Coding Style & Naming Conventions

Use four-space indentation and match surrounding Swift style. Use `UpperCamelCase` for types and `lowerCamelCase` for methods and properties. Preserve existing `LBX` public names and API compatibility. Keep reusable behavior in `Source/` and demo customization in `swiftScan/`.

The app target and `.swift-version` specify Swift 5. No formatter or linter configuration is checked in. Avoid broad formatting changes; prefer `guard` or optional binding when editing unsafe unwraps.

## Testing Guidelines

There is no automated test target or coverage threshold. Verify relevant changes manually: QR/barcode recognition, album callbacks, permission denial, continuous scanning, animations, and returning to the scanner. Camera and flash checks require a physical device. Record device, OS, and results in the PR. Documentation-only changes do not require builds.

## Commit & Pull Request Guidelines

History uses brief English and Chinese summaries without a consistent prefix convention. Write focused, descriptive commits, such as `Fix album recognition callback`.

PRs should explain the problem, changed behavior, linked issues where applicable, and validation performed. Include screenshots for visual changes and identify public API or compatibility changes. Keep fixes scoped and exclude generated build files and personal Xcode settings.
