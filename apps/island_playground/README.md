# Flutter Scene Island Playground

An unofficial community demo for testing a complete third-person game loop
with Flutter Scene. Dash explores a deterministic 256 x 256 island, gathers
resources, builds structures, restores relay stations, and finds three
procedurally modelled companion drones.

This app is intentionally independent of any private story or character IP.
It is a non-publishable workspace app, not an official Flutter product.

## What it validates

- animated GLB loading and locomotion blending with Dash
- camera-relative keyboard, touch, and gamepad-style movement
- chunked procedural terrain and instanced resources
- terrain picking, collision rules, gathering, crafting, and building
- time-of-day lighting, shadows, fog, emissive lamps, bloom, and reflections
- responsive Flutter HUD layered over a Flutter Scene viewport
- adaptive render quality and frame-time instrumentation
- deterministic UI automation through Dart MCP and Marionette MCP

Dash is loaded from `assets/models/dash.glb`. The three companion drones are
built from Flutter Scene primitives at runtime, so no additional character
assets are required.

## Asset license

The Dash model is adapted from `bdero/flutter-scene-example` revision
`409e02d294e8b5e1033da0957e87798f000b4723` and is licensed under
CC BY-SA 4.0. See [`../../third_party/dash/README.md`](../../third_party/dash/README.md)
and [`../../THIRD_PARTY_NOTICES.md`](../../THIRD_PARTY_NOTICES.md). Flutter and
the related trademarks are owned by Google LLC; this demo does not imply
endorsement by Google or the Flutter team.

## Run

From the repository root:

```bash
mise exec -- flutter pub get
mise exec -- flutter run -d macos \
  --enable-flutter-gpu \
  --dart-define=SCENE_PLAYGROUND_SKIP_INTRO=true
```

## Automation

Debug native builds register these custom Marionette extensions:

- `scenePlayground.inspectIsland`
- `scenePlayground.setGraphicsQuality`
- `scenePlayground.setVisualOption`
- `scenePlayground.setTimeOfDay`
- `scenePlayground.keyInput`
- `scenePlayground.releaseKeys`
- `scenePlayground.openScenario`
- `scenePlayground.selectTool`
- `scenePlayground.buildAt`
- `scenePlayground.grantResources`
- `scenePlayground.craftRecipe`
- `scenePlayground.performObjective`
- `scenePlayground.performContextAction`
- `scenePlayground.advanceCampaign`
- `scenePlayground.chooseEnding`
- `scenePlayground.resetIsland`

Use `scenePlayground.inspectIsland` after state-changing calls. The extension
arguments and returned fields are documented in
`lib/automation/marionette_extensions.dart`.
