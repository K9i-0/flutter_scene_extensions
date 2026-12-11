# Flutter Scene Extensions

- Read `AGENTS.md` before editing.
- Keep generic glTF features in upstream Flutter Scene, VRM semantics in
  `packages/flutter_scene_vrm`, and camera/UI/game behavior in `apps/`.
- Keep playgrounds non-publishable and the VRM package on `0.x` until the Git
  dependency can be replaced by a hosted Flutter Scene release.
- Add tests and public API documentation with behavior changes.
- Record source revision, checksum, license, attribution, redistribution, and
  modification terms for every model or media asset.
- Run `mise exec -- dart run tool/check.dart`; use `--build` for renderer or
  platform changes.
