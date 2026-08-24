# Flutter Scene upstream plan

Development uses `K9i-0/flutter_scene` at commit
`8d340138f80d1fb5d09d163f62ab836be9379e2e` while the public API and tests are
stabilized.

Prepare generic changes as independent pull requests:

1. Preserve and decode generic glTF morph targets.
2. Decode sparse accessors used by standard glTF assets.
3. Retain source glTF node identifiers needed by extension layers.

Each pull request must avoid VRM-specific types, include focused tests, and
explain the generic glTF use case. Do not enable pub.dev publication until a
hosted Flutter Scene version exposes the required APIs and the Git dependency
has been removed.
