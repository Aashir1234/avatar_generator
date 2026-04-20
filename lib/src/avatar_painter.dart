import 'package:flutter/material.dart';
import 'avatar_enums.dart';

/// A [CustomPainter] that draws a silhouette avatar.
/// 
/// It uses paths to draw the head, shoulders, and short hair silhouette.
class AvatarPainter extends CustomPainter {
  /// The shape of the avatar background.
  final AvatarShape shape;

  /// The background color of the avatar.
  final Color backgroundColor;

  /// The foreground color (silhouette) of the avatar.
  final Color foregroundColor;

  /// Creates an [AvatarPainter].
  AvatarPainter({
    required this.shape,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // 1. Draw background shape
    if (shape == AvatarShape.circular) {
      final center = Offset(size.width / 2, size.height / 2);
      final radius = size.width / 2;
      canvas.drawCircle(center, radius, paint);
    } else {
      canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
    }

    // 2. Prepare canvas for silhouette with scaling and clipping
    canvas.save();
    
    // Scale to 100x100 for easy path definitions
    canvas.scale(size.width / 100, size.height / 100);

    // CLIP to the background shape to prevent overflow
    final clipPath = Path();
    if (shape == AvatarShape.circular) {
      clipPath.addOval(const Rect.fromLTWH(0, 0, 100, 100));
    } else {
      clipPath.addRect(const Rect.fromLTWH(0, 0, 100, 100));
    }
    canvas.clipPath(clipPath);

    final silhouettePaint = Paint()
      ..color = foregroundColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    _drawDefaultSilhouette(canvas, silhouettePaint);

    canvas.restore();
  }

  void _drawDefaultSilhouette(Canvas canvas, Paint paint) {
    // Shoulders
    final shoulderPath = Path()
      ..moveTo(10, 100)
      ..quadraticBezierTo(20, 70, 50, 70)
      ..quadraticBezierTo(80, 70, 90, 100)
      ..close();
    canvas.drawPath(shoulderPath, paint);

    // Head/Face shape
    canvas.drawCircle(const Offset(50, 45), 18, paint);

    // Hair silhouette (Short/Generic style)
    final hairPath = Path()
      ..moveTo(32, 45)
      ..cubicTo(32, 22, 68, 22, 68, 45)
      ..close();
    canvas.drawPath(hairPath, paint);
  }

  @override
  bool shouldRepaint(covariant AvatarPainter oldDelegate) {
    return oldDelegate.shape != shape ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.foregroundColor != foregroundColor;
  }
}
