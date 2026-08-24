# flutter_scene_vrm

Experimental VRM 1.0 runtime support for
[Flutter Scene](https://github.com/flutter/flutter_scene).

The package is the VRM-specific half of a two-layer architecture:

1. The `K9i-0/flutter_scene` fork owns generic glTF morph targets and
   source-node IDs.
2. This package parses `VRMC_vrm`, maps preset/custom expressions to generic
   morph targets, and exposes `VrmAvatar.setExpression`.

The current validation scope is VRM 1.0 loading, metadata and humanoid
discovery, CPU
expression morphs, and engine-independent `VrmFaceTrackingFrame`,
`VrmUpperBodyTrackingFrame`, and `VrmArmTrackingFrame` inputs handled by
`VrmFaceTrackingDriver`. The driver maps normalized head pose across the VRM
`spine` / `chest` / `upperChest` / `neck` / `head` rest rotations, maps
shoulder and elbow angles to the arm hierarchy, and maps eye/mouth values to
VRM expressions. Natural, anime-style counter-roll, and legacy head-only
profiles are available. Detector confidence blends cropped upper-body and arm
observations with safe face-derived or A-pose fallbacks. Torso and arm motion
use independent smoothing rates. Camera or detector packages deliberately stay
in the app layer.

MToon, SpringBone, node constraints, look-at, expression override semantics,
GPU/per-instance morph weights, and audio lip-sync remain next-stage work.

## Requirements

- Flutter 3.47.0 or newer
- the pinned Flutter Scene fork declared in `pubspec.yaml`

The fork is temporary and carries generic glTF capabilities needed by this
package. Those changes will be proposed upstream only after the package and
playgrounds are stable.

## Minimal use

```dart
final bytes = await rootBundle.load('assets/avatar.vrm');
final avatar = await VrmAvatar.fromBytes(bytes.buffer.asUint8List());

scene.add(avatar.root);
avatar.setExpression('happy', 0.8);
```

Check `avatar.document.meta` before distributing a model. It exposes the VRM
permission and license fields, but applications remain responsible for
interpreting and complying with those terms.

## Status

The package starts at `0.1.0` and is intentionally marked `publish_to: none`
while its public API, tests, and upstream engine changes are being validated.
It is not yet a complete implementation of the VRM 1.0 specification.
