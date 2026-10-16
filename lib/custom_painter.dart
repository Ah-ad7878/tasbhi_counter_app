import 'dart:math';

import 'package:flutter/material.dart';

class BallPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    //calculate value here
    final Size(:width, :height) = size;
    final center = Offset(width / 2, height / 2);
    final radius = min(width, height) / 2;

    //center circle value
    final centerradius = radius * 0.07;

    //draw paint for circle ball
    final paint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.4),
        radius: 0.95,
        colors: const [
          Color(0xFFB85335),
          Color(0xFF7A2E19),
          Color(0xFF4A180B),
          Color(0xFF260A04),
        ],
        stops: const [0.0, 0.45, 0.8, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    final midCirclePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    //draw ball here
    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(center, centerradius, midCirclePaint);
  }

  @override
  bool shouldRepaint(BallPainter oldDelegate) => false;

  @override
  bool shouldRebuildSemantics(BallPainter oldDelegate) => false;
}
