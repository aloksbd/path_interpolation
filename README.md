## Overview

Flutter demo for interacting with points on a canvas and visualizing derived geometry:

- **Input**: draggable points (candidates + path points)
- **Derived geometry**: best-fit line, projections, a “reduced” point
- **Rendering**: smooth path through points, repeated circle centers along the path, and a tail clip region

The code is intentionally structured to keep UI painting/gestures separate from geometry math.

## Setup

- **Install deps**:

```bash
flutter pub get
```

- **Run**:

```bash
flutter run
```

## Project structure (high level)

- **Canvas UI**
  - `lib/canvas/canvas_page.dart`: hosts the gesture detector and custom painter
  - `lib/canvas/painters/*`: draws points, lines, circles, and paths
- **ViewModels**
  - `lib/viewmodel/canvas_view_model.dart`: thin orchestrator; stable API used by UI
  - `lib/viewmodel/helpers/points_view_model.dart`: point storage + hit-test + mutation
  - `lib/viewmodel/helpers/canvas_geometry_view_model.dart`: best-fit/projection/reduction outputs for rendering
  - `lib/viewmodel/helpers/canvas_path_view_model.dart`: returns path and circles in path for rendering including end clipping
- **Geometry (pure logic)**
  - `lib/geometry/*`: stateless services/utilities (best-fit, projection, path generation, etc.)
