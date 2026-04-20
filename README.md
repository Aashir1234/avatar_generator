# vector_avatar_generator

A Flutter package to generate circular or square silhouette avatars using `CustomPainter`. Optimized for performance and high-quality vector-like rendering.

## Features

- **High Performance**: Uses `CustomPainter` for minimal overhead and efficient rendering.
- **Customizable Shapes**: Support for both circular and square avatars.
- **Customizable Colors**: Change background and foreground colors to match your app's theme.
- **Scalable**: Perfect vector-like scaling to any width and height.
- **Simple API**: Easy to integrate with just a few lines of code.
- **Zero Dependencies**: No external packages required (uses only Flutter SDK).

## Installation

Add `vector_avatar_generator` to your `pubspec.yaml` file:

```yaml
dependencies:
  vector_avatar_generator: ^1.0.0
```

Or run this command in your terminal:

```bash
flutter pub add vector_avatar_generator
```

## Usage

Import the package:

```dart
import 'package:vector_avatar_generator/vector_avatar_generator.dart';
```

### Basic Circular Avatar

```dart
AvatarGenerator(
  width: 80,
  height: 80,
)
```

### Square Avatar with Custom Colors

```dart
AvatarGenerator(
  width: 100,
  height: 100,
  shape: AvatarShape.square,
  backgroundColor: Colors.blueGrey.shade100,
  foregroundColor: Colors.blueGrey.shade700,
)
```

## API Documentation

### AvatarGenerator Widget

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `width` | `double` | Yes | - | Width of the avatar |
| `height` | `double` | Yes | - | Height of the avatar |
| `shape` | `AvatarShape` | No | `AvatarShape.circular` | Shape: `.circular` or `.square` |
| `backgroundColor` | `Color` | No | `Colors.grey` | Background color of the avatar |
| `foregroundColor` | `Color` | No | `Colors.white` | Silhouette color |

### AvatarShape Enum

- `AvatarShape.circular`: Renders a circular background.
- `AvatarShape.square`: Renders a square background.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
