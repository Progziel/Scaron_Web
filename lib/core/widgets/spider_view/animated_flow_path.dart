import 'package:flutter/material.dart';

class AnimatedFlowLinePainter extends StatefulWidget {
  final Offset start;
  final Offset end;
  final Color color;
  final double strokeWidth;
  final Duration duration;
  final bool isAnimating;

  const AnimatedFlowLinePainter({
    super.key,
    required this.start,
    required this.end,
    required this.color,
    required this.isAnimating,
    this.strokeWidth = 3,
    this.duration = const Duration(seconds: 2),
  });

  @override
  State<AnimatedFlowLinePainter> createState() => _AnimatedFlowLinePainterState();
}

class _AnimatedFlowLinePainterState extends State<AnimatedFlowLinePainter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    if (widget.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(AnimatedFlowLinePainter oldWidget) {
    if (widget.isAnimating && !oldWidget.isAnimating) {
      _controller.repeat();
    } else if (!widget.isAnimating && oldWidget.isAnimating) {
      _controller.stop();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return CustomPaint(
          painter: _FlowPainter(
            start: widget.start,
            end: widget.end,
            color: widget.color,
            progress: _controller.value,
            strokeWidth: widget.strokeWidth,
            isAnimating: widget.isAnimating,
          ),
        );
      },
    );
  }
}

class _FlowPainter extends CustomPainter {
  final Offset start;
  final Offset end;
  final Color color;
  final double progress;
  final double strokeWidth;
  final bool isAnimating;

  _FlowPainter({
    required this.start,
    required this.end,
    required this.color,
    required this.progress,
    required this.strokeWidth,
    required this.isAnimating,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Base line
    canvas.drawLine(start, end, paint);

    if (isAnimating) {
      // Moving dots
      const dotCount = 8;
      for (int i = 0; i < dotCount; i++) {
        final t = (progress + i / dotCount) % 1.0;
        final dx = start.dx + (end.dx - start.dx) * t;
        final dy = start.dy + (end.dy - start.dy) * t;
        final dotPaint = Paint()
          ..color = color
          ..style = PaintingStyle.fill;
        canvas.drawCircle(Offset(dx, dy), 4, dotPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
