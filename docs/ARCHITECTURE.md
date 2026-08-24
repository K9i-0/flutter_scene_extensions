# Architecture

```text
Flutter UI, cameras, input, and product features
  -> flutter_scene_vrm
       VRM metadata, humanoid map, expressions, tracking driver
    -> flutter_scene fork
         generic glTF import, morph targets, scene graph, and rendering
```

`flutter_scene_vrm` must not import camera, ML, platform-channel, UI, or game
state packages. It accepts renderer-independent normalized tracking frames.

The playgrounds are consumers, not sources of public package API. Code can move
from a playground into a package only after it has a reusable contract and
package-level tests.
