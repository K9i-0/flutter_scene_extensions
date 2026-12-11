# Flutter Scene Extensions

This repository contains community Flutter Scene extension packages and
non-published validation apps. It is independent from Google, Flutter, Dart,
and the Flutter Scene project.

## Ground truth

- Architecture: `docs/ARCHITECTURE.md`
- Support claims: `docs/FEATURE_MATRIX.md`
- Fork and upstream boundary: `docs/UPSTREAM_PLAN.md`
- Asset rights: `THIRD_PARTY_NOTICES.md` and asset-local README/LICENSE files
- Required Flutter: 3.47.0 or newer; use `.mise.toml`

## Hard rules

- Keep `packages/flutter_scene_vrm` free of camera, UI, ML, game, and platform-channel dependencies.
- Keep playground packages on `publish_to: none`.
- Keep `flutter_scene_vrm` on `0.x` and `publish_to: none` until its Git dependency can be replaced by a compatible hosted Flutter Scene release.
- Put generic glTF behavior in upstream Flutter Scene, not in VRM-named APIs.
- Do not claim parsed-only features are implemented.
- Do not add or replace models without recording provenance, revision, checksum, license, redistribution, modification, and attribution requirements.
- Never remove or rewrite embedded VRM license metadata.
- Do not use Flutter or Dash branding in a way that implies official status or endorsement.

## Validation

Run `mise exec -- dart run tool/check.dart` after code changes. Use `--build` for
the full macOS, web, Android, and iOS simulator build matrix. UI changes must be
verified through Dart MCP and Marionette MCP. Use the app-specific inspection
and deterministic scenario extensions documented in each playground README.

## AI workflow

Use `develop-flutter-scene-extensions` for package, fork, VRM, renderer,
playground, asset, and release work. Keep public API documentation and tests in
the same change. Prefer outcome and acceptance criteria over prescriptive
implementation steps. Preserve unrelated user changes.
