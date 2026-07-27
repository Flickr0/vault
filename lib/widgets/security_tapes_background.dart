import 'dart:math';
import 'dart:developer' as developer;
import 'package:flutter/material.dart';

class SecurityTapesBackground extends StatelessWidget {
  const SecurityTapesBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    developer.log('SecurityTapesBackground.build — screen: $screen');

    return Positioned.fill(
      child: IgnorePointer(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final w = constraints.maxWidth;
            final h = constraints.maxHeight;
            developer.log('LayoutBuilder — $w x $h');
            return CustomPaint(
              size: Size(w, h),
              painter: _TapePainter(),
            );
          },
        ),
      ),
    );
  }
}

class _TapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    developer.log('paint() — $size');

    const tapeWidth = 52.0;
    const angle = -18.0 * pi / 180;

    final bluePaint = Paint()..color = Colors.blue.withValues(alpha: 0.6);
    final greenPaint = Paint()..color = Colors.green.withValues(alpha: 0.6);

    // Tape 1: blue — starts top-left (off-screen), rotates -18° toward bottom-right
    canvas.save();
    canvas.translate(-200, -200);
    canvas.rotate(angle);
    canvas.drawRect(
      Rect.fromLTWH(0, -tapeWidth / 2, 3000, tapeWidth),
      bluePaint,
    );
    canvas.restore();

    // Tape 2: green — starts bottom-right (off-screen), rotates -18° toward top-left
    canvas.save();
    canvas.translate(size.width + 200, size.height + 200);
    canvas.rotate(angle);
    canvas.drawRect(
      Rect.fromLTWH(-3000, -tapeWidth / 2, 3000, tapeWidth),
      greenPaint,
    );
    canvas.restore();

    developer.log('Drew blue and green strips');
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
