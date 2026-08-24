# Contributing

Run `mise exec -- dart run tool/check.dart` before submitting a change. Public
API changes require tests and an entry in `packages/flutter_scene_vrm/CHANGELOG.md`.

Keep VRM-specific behavior in `flutter_scene_vrm`. Changes that are useful to
all glTF users belong in the Flutter Scene fork first and should be prepared as
small upstream pull requests with renderer-independent tests.

Do not add an asset without recording its source, exact revision, checksum,
license, attribution, redistribution terms, and modification terms in
`THIRD_PARTY_NOTICES.md`.
