import 'package:flutter/material.dart';
import 'avatar_constants.dart';
import 'avatar_enums.dart';
import 'avatar_painter.dart';

/// A production-ready widget that generates a silhouette avatar.
///
/// Use this widget to display a placeholder avatar. 
/// It supports both circular and square shapes.
class AvatarGenerator extends StatelessWidget {
  /// The shape of the avatar background. Defaults to [AvatarShape.circular].
  final AvatarShape shape;

  /// The width of the avatar widget.
  final double width;

  /// The height of the avatar widget.
  final double height;

  /// The background color of the avatar. Defaults to [Colors.grey].
  final Color backgroundColor;

  /// The color of the silhouetted figure. Defaults to [Colors.white].
  final Color foregroundColor;

  /// Creates an [AvatarGenerator].
  ///
  /// The [width] and [height] arguments are required.
  const AvatarGenerator({
    super.key,
    required this.width,
    required this.height,
    this.shape = AvatarShape.circular,
    this.backgroundColor = AvatarConstants.defaultBackgroundColor,
    this.foregroundColor = AvatarConstants.defaultForegroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: CustomPaint(
        painter: AvatarPainter(
          shape: shape,
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
        ),
      ),
    );
  }
}
