# Flutter Scene Extensions

Community extensions and runnable validation apps for
[`flutter_scene`](https://github.com/bdero/flutter_scene).

This repository is independent and is not affiliated with or endorsed by
Google, Flutter, the Dart team, or the Flutter Scene maintainers.

## Workspace

| Path | Purpose | Published |
| --- | --- | --- |
| `packages/flutter_scene_vrm` | VRM 1.0 parsing, expressions, humanoid control, and tracking inputs | Planned as `0.x`; currently disabled |
| `apps/vrm_playground` | VRM renderer and camera-tracking validation app | No |
| `apps/island_playground` | Procedural island, streaming, lighting, input, and performance validation app | No |

All members require Flutter 3.47 or newer. Development currently pins the
Flutter Scene fork described in [UPSTREAM_PLAN.md](docs/UPSTREAM_PLAN.md).
Publishing stays disabled until the required generic glTF changes are available
from a hosted `flutter_scene` release.

## Setup

```sh
mise install
mise exec -- flutter pub get
mise exec -- dart run tool/check.dart
```

Use `mise exec -- dart run tool/check.dart --build` for the slower build matrix.
The latest local validation record is in
[docs/VALIDATION.md](docs/VALIDATION.md).

## Third-party assets

Third-party models are validation assets and are not covered by this
repository's BSD-3-Clause license. See
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) and each asset directory.
