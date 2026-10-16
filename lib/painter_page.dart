import 'package:flutter/material.dart';
import 'package:tasbhi_counter_app/custom_painter.dart';
import 'package:tasbhi_counter_app/ring_progress.dart';

class PainterPage extends StatefulWidget {
  final double progress;
  const PainterPage({super.key, required this.progress});

  @override
  State<PainterPage> createState() => _PainterPageState();
}

class _PainterPageState extends State<PainterPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
  }

  @override
  void didUpdateWidget(covariant PainterPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      height: 250,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(250, 250),
            painter: RingProgress(progress: widget.progress),
          ),

          RotationTransition(
            turns: _animation,
            child: CustomPaint(
              size: const Size(160, 160),
              painter: BallPainter(),
            ),
          ),
        ],
      ),
    );
  }
}
