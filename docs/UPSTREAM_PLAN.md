# Flutter Scene upstream plan

**2026-12-11: every member now uses hosted `flutter_scene: ^0.24.6`.** The Git
dependency on `K9i-0/flutter_scene` (`8d340138f80d1fb5d09d163f62ab836be9379e2e`)
was removed. Upstream ships GPU morph targets driven through
`Node.setMorphWeights`, and `VrmAvatar` recovers source node indices by walking
the glTF and engine trees together (the importer keeps one node per glTF node
in source order), so the fork-only `GltfSourceComponent` and
`MorphTargetController` are no longer needed. The history below is kept for
reference.

Development previously used `K9i-0/flutter_scene` at commit
`8d340138f80d1fb5d09d163f62ab836be9379e2e` while the public API and tests were
stabilized.

Prepare generic changes as independent pull requests:

1. Preserve and decode generic glTF morph targets.
2. Decode sparse accessors used by standard glTF assets.
3. Retain source glTF node identifiers needed by extension layers.

Each pull request must avoid VRM-specific types, include focused tests, and
explain the generic glTF use case. Do not enable pub.dev publication until a
hosted Flutter Scene version exposes the required APIs and the Git dependency
has been removed.
