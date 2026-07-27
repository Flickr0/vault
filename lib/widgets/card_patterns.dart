import 'dart:math' as math;
import 'package:flutter/material.dart';

enum CardPattern { spotify, github, paypal, apple, discord, netflix, google, dropbox }

class CardPatternPainter extends CustomPainter {
  final CardPattern pattern;
  final Color color;

  CardPatternPainter({required this.pattern, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (pattern) {
      case CardPattern.spotify:
        _paintSoundWaves(canvas, size, paint);
        break;
      case CardPattern.github:
        _paintCodeBrackets(canvas, size, paint);
        break;
      case CardPattern.paypal:
        _paintFinancialLines(canvas, size, paint);
        break;
      case CardPattern.apple:
        _paintTitaniumReflections(canvas, size, paint);
        break;
      case CardPattern.discord:
        _paintParticles(canvas, size, fillPaint);
        break;
      case CardPattern.netflix:
        _paintNetflixN(canvas, size, paint);
        break;
      case CardPattern.google:
        _paintGoogleCircles(canvas, size, paint);
        break;
      case CardPattern.dropbox:
        _paintCloudOutline(canvas, size, paint);
        break;
    }
  }

  void _paintSoundWaves(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(42);
    for (int i = 0; i < 12; i++) {
      final x = size.width * 0.15 + rng.nextDouble() * size.width * 0.7;
      final y = size.height * 0.1 + rng.nextDouble() * size.height * 0.8;
      final w = 12.0 + rng.nextDouble() * 20.0;
      final path = Path();
      path.moveTo(x - w / 2, y);
      path.cubicTo(x - w / 4, y - 6, x + w / 4, y + 6, x + w / 2, y);
      canvas.drawPath(path, paint);
    }
  }

  void _paintCodeBrackets(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(17);
    for (int i = 0; i < 6; i++) {
      final x = size.width * 0.1 + rng.nextDouble() * size.width * 0.75;
      final y = size.height * 0.15 + rng.nextDouble() * size.height * 0.65;
      final s = 8.0 + rng.nextDouble() * 6.0;

      final openBracket = Path()
        ..moveTo(x + s, y - s)
        ..lineTo(x, y - s)
        ..lineTo(x, y + s)
        ..lineTo(x + s, y + s);
      canvas.drawPath(openBracket, paint);

      final closeBracket = Path()
        ..moveTo(x + s + 10, y - s)
        ..lineTo(x + s * 2 + 10, y - s)
        ..lineTo(x + s * 2 + 10, y + s)
        ..lineTo(x + s + 10, y + s);
      canvas.drawPath(closeBracket, paint);
    }
  }

  void _paintFinancialLines(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(33);
    for (int i = 0; i < 10; i++) {
      final x1 = size.width * 0.1 + rng.nextDouble() * size.width * 0.8;
      final y1 = size.height * 0.1 + rng.nextDouble() * size.height * 0.8;
      final x2 = x1 + (rng.nextDouble() - 0.5) * 40;
      final y2 = y1 + (rng.nextDouble() - 0.5) * 20;
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paint);
    }
    for (int i = 0; i < 4; i++) {
      final x = size.width * 0.2 + i * size.width * 0.18;
      canvas.drawLine(
        Offset(x, size.height * 0.15),
        Offset(x, size.height * 0.85),
        paint,
      );
    }
  }

  void _paintTitaniumReflections(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(7);
    for (int i = 0; i < 8; i++) {
      final x = rng.nextDouble() * size.width;
      final y = rng.nextDouble() * size.height;
      final length = 30.0 + rng.nextDouble() * 50.0;
      final angle = -0.3 + rng.nextDouble() * 0.2;
      final path = Path()
        ..moveTo(x, y)
        ..lineTo(x + length * math.cos(angle), y + length * math.sin(angle));
      canvas.drawPath(path, paint);
    }
  }

  void _paintParticles(Canvas canvas, Size size, Paint fillPaint) {
    final rng = math.Random(99);
    for (int i = 0; i < 18; i++) {
      final x = size.width * 0.08 + rng.nextDouble() * size.width * 0.84;
      final y = size.height * 0.08 + rng.nextDouble() * size.height * 0.84;
      final r = 1.0 + rng.nextDouble() * 2.0;
      canvas.drawCircle(Offset(x, y), r, fillPaint);
    }
  }

  void _paintNetflixN(Canvas canvas, Size size, Paint paint) {
    final cx = size.width * 0.5;
    final cy = size.height * 0.45;
    final w = size.width * 0.18;
    final h = size.height * 0.25;
    final path = Path()
      ..moveTo(cx - w, cy + h)
      ..lineTo(cx - w, cy - h)
      ..lineTo(cx - w * 0.3, cy + h * 0.3)
      ..lineTo(cx + w * 0.3, cy - h * 0.3)
      ..lineTo(cx + w, cy - h)
      ..lineTo(cx + w, cy + h)
      ..lineTo(cx + w * 0.3, cy - h * 0.1)
      ..lineTo(cx - w * 0.3, cy + h * 0.1)
      ..close();
    canvas.drawPath(path, paint);
  }

  void _paintGoogleCircles(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(55);
    for (int i = 0; i < 5; i++) {
      final x = size.width * 0.15 + rng.nextDouble() * size.width * 0.7;
      final y = size.height * 0.15 + rng.nextDouble() * size.height * 0.7;
      final r = 10.0 + rng.nextDouble() * 18.0;
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  void _paintCloudOutline(Canvas canvas, Size size, Paint paint) {
    final rng = math.Random(11);
    for (int i = 0; i < 3; i++) {
      final x = size.width * 0.15 + i * size.width * 0.28;
      final y = size.height * 0.3 + rng.nextDouble() * size.height * 0.3;
      final path = Path()
        ..moveTo(x, y + 8)
        ..arcToPoint(Offset(x + 8, y), radius: const Radius.circular(8))
        ..arcToPoint(Offset(x + 20, y - 4), radius: const Radius.circular(10))
        ..arcToPoint(Offset(x + 30, y + 2), radius: const Radius.circular(8))
        ..arcToPoint(Offset(x + 32, y + 8), radius: const Radius.circular(6))
        ..lineTo(x, y + 8);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CardPatternPainter oldDelegate) =>
      oldDelegate.pattern != pattern || oldDelegate.color != color;
}

CardPattern patternForName(String name) {
  switch (name) {
    case 'Spotify':
      return CardPattern.spotify;
    case 'GitHub':
      return CardPattern.github;
    case 'Paypal':
      return CardPattern.paypal;
    case 'Apple':
      return CardPattern.apple;
    case 'Discord':
      return CardPattern.discord;
    case 'Netflix':
      return CardPattern.netflix;
    case 'Google':
      return CardPattern.google;
    case 'Dropbox':
      return CardPattern.dropbox;
    default:
      return CardPattern.spotify;
  }
}
