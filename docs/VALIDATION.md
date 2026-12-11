# Validation record

## 2026-12-11

Switched every member to hosted `flutter_scene: ^0.24.6` on Flutter 3.50.3
(Dart 3.14.3), macOS arm64. Analyzer reports no issues; tests pass in all
three members (12 in `flutter_scene_vrm`, including the new source-node mapping
test against `VRM1_Constraint_Twist_Sample.vrm`). The VRM playground macOS
debug build loads and renders the sample, and the Happy expression visibly
changes the face. `dart run tool/check.dart --build`, Android, iOS and Web
builds were not rerun.

## 2026-08-24

Environment:

- Flutter 3.47.1 stable
- Dart 3.13.1
- macOS arm64
- Flutter Scene fork `8d340138f80d1fb5d09d163f62ab836be9379e2e`

`mise exec -- dart run tool/check.dart --build` passed:

- format check across packages, apps, and tooling
- analyzer and 52 tests across all three workspace members
- VRM playground macOS, Android, and unsigned iOS device debug builds
- island playground macOS debug build
- island playground Web release build
- island playground Android debug APK build
- island playground iOS Simulator debug build

The island playground was also launched on macOS and inspected through
Marionette. `scenePlayground.inspectIsland` reported the character set as
Dash, Scout Drone, Climber Drone, and Lantern Drone, with no runtime errors.
Rightward input updated both position and facing in the same camera-relative
direction. The night preset activated the camp light and time-dependent scene
appearance.

Known toolchain warnings:

- The Google ML Kit iOS plugins still use CocoaPods and do not publish Swift
  Package Manager manifests. The VRM playground therefore explicitly disables
  SwiftPM, uses CocoaPods' default static linkage, and keeps a checked-in
  `Podfile.lock`. Its `post_integrate` hook also records an explicit
  `Runner -> Pods-Runner` dependency for clean Xcode 26 builds.
- Current Google ML Kit binaries do not support the arm64 iOS Simulator used by
  hosted Apple Silicon runners. CI therefore validates an unsigned iOS device
  build; physical-device execution remains part of release qualification.
