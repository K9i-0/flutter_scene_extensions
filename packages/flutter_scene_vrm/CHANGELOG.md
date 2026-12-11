## Unreleased

- Depend on hosted `flutter_scene: ^0.24.6` instead of the `K9i-0/flutter_scene`
  fork.
- Map glTF source nodes by walking the glTF and engine node trees together,
  and drive expressions through `Node.setMorphWeights`.
- Add `VrmDocument.nodeChildren` and `VrmDocument.sceneRootNodes`.

## 0.1.0

- Parse VRM 1.0 metadata, humanoid bones, and preset/custom expressions.
- Load VRM avatars through Flutter Scene and drive expression morph targets.
- Map normalized face, upper-body, shoulder, and arm tracking signals onto a
  VRM humanoid rig.
- Expose natural, anime, and head-only body-follow profiles.
