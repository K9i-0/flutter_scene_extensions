# Commands and automation

## Workspace checks

```sh
mise exec -- flutter pub get
mise exec -- dart run tool/check.dart
mise exec -- dart run tool/check.dart --build
```

## Package publication audit

Run from `packages/flutter_scene_vrm` only after removing `publish_to: none` and
the Git dependency:

```sh
dart pub publish --dry-run
flutter pub outdated
dart doc
```

## Marionette

- VRM state: `scenePlayground.inspectVrm`
- Deterministic VRM tracking: `scenePlayground.injectFace`
- Island state: `scenePlayground.inspectIsland`
- Deterministic island scenario: `scenePlayground.openScenario`

Read each playground README for the full extension schema. Reconnect Marionette
after a hot restart.
