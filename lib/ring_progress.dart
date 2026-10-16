import 'dart:math';

import 'package:flutter/material.dart';

class RingProgress extends CustomPainter {
  final double progress;
  RingProgress({required this.progress});
  @override
  void paint(Canvas canvas, Size size) {
    //calculate value here
    final Size(:width, :height) = size;
    final center = Offset(width / 2, height / 2);
    final radius = (width / 2) - 15;

    const double startAngle = pi * 0.75;
    const double sweepAngle = pi * 1.5;

    //create ring paint
    final ringPaint = Paint()
      ..color = const Color(0xFFEADBCA).withValues(alpha: 0.6)
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Active Progress Ring Paint
    final activePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..shader = const SweepGradient(
        colors: [Color(0xFFC59B4E), Color(0xFFE0C27B), Color(0xFFC59B4E)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    //outer glow
    final outerPaint = Paint()
      ..color = const Color(0xFFC59B4E).withValues(alpha: 0.3)
      ..strokeWidth = 16
      ..style = PaintingStyle.stroke
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, 8);

    //draw bar here
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      ringPaint,
    );

    if (progress > 0) {
      final currentAngle = sweepAngle * progress;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        currentAngle,
        false,
        outerPaint,
      );

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        currentAngle,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(RingProgress oldDelegate) =>
      oldDelegate.progress != progress;

  @override
  bool shouldRebuildSemantics(RingProgress oldDelegate) => false;
}
