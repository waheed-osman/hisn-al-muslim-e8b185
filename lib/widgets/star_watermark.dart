import 'dart:math' as math;
import 'package:flutter/material.dart';

class StarWatermark extends StatelessWidget {
  final double size;
  final Color? color;

  const StarWatermark({super.key, this.size = 24, this.color});

  @override
  Widget build(BuildContext context) {
    final defaultColor = Theme.of(context).colorScheme.primary.withValues(alpha: 0.12);
    return CustomPaint(
      size: Size(size, size),
      painter: StarPainter(color: color ?? defaultColor),
    );
  }
}

class StarPainter extends CustomPainter {
  final Color color;

  StarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawCircle(center, radius * 0.85, paint);

    final path = Path();
    for (int i = 0; i < 4; i++) {
      final angle = i * math.pi / 2;
      final x1 = center.dx + radius * 0.9 * math.cos(angle);
      final y1 = center.dy + radius * 0.9 * math.sin(angle);
      final x2 = center.dx - radius * 0.9 * math.cos(angle);
      final y2 = center.dy - radius * 0.9 * math.sin(angle);
      path.moveTo(x1, y1);
      path.lineTo(x2, y2);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
