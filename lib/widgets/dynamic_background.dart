import 'package:flutter/material.dart';
import '../models/vault_item.dart';
import '../theme/app_theme.dart';

class DynamicBackground extends StatelessWidget {
  final double page;
  final bool isDark;

  const DynamicBackground({
    super.key,
    required this.page,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    final max = (vaultItems.length - 1).toDouble();
    final p = page.clamp(0.0, max);
    final left = p.toInt();
    final right = (left + 1).clamp(0, vaultItems.length - 1);
    final t = p - left;

    final leftAccent = vaultItems[left].accentColor;
    final rightAccent = vaultItems[right].accentColor;

    final primary = Color.lerp(_darkPrimary(leftAccent), _darkPrimary(rightAccent), t)!;
    final secondary = Color.lerp(_darkSecondary(leftAccent), _darkSecondary(rightAccent), t)!;

    final accent = Color.lerp(leftAccent, rightAccent, t)!;

    final baseTop = isDark ? AppColors.bgDark : AppColors.bg;
    final baseBottom = isDark ? AppColors.bgDarkBottom : AppColors.surface;

    final w = screen.width;
    final h = screen.height;
    final b1x = w * 0.1 + (w * 0.45) * t;
    final b1y = h * 0.05 + (h * 0.10) * t;
    final b2x = w * 0.6 - (w * 0.45) * t;
    final b2y = h * 0.55 + (h * 0.10) * t;

    final topColor = isDark
        ? Color.lerp(baseTop, primary, 0.15)!
        : Color.lerp(baseTop, accent, 0.03)!;
    final bottomColor = isDark
        ? Color.lerp(baseBottom, secondary, 0.10)!
        : Color.lerp(baseBottom, accent, 0.02)!;

    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [topColor, bottomColor],
                ),
              ),
            ),
            Positioned(
              left: b1x - 200,
              top: b1y - 200,
              child: _Blob(diameter: 420, color: primary, opacity: isDark ? 0.10 : 0.06),
            ),
            Positioned(
              left: b2x - 175,
              top: b2y - 175,
              child: _Blob(diameter: 360, color: secondary, opacity: isDark ? 0.08 : 0.05),
            ),
          ],
        ),
      ),
    );
  }

  static Color _darkPrimary(Color accent) {
    final hsl = HSLColor.fromColor(accent);
    return HSLColor.fromAHSL(
      1.0,
      hsl.hue,
      (hsl.saturation * 0.25).clamp(0.0, 1.0),
      0.14,
    ).toColor();
  }

  static Color _darkSecondary(Color accent) {
    final hsl = HSLColor.fromColor(accent);
    return HSLColor.fromAHSL(
      1.0,
      hsl.hue,
      (hsl.saturation * 0.20).clamp(0.0, 1.0),
      0.11,
    ).toColor();
  }
}

class _Blob extends StatelessWidget {
  final double diameter;
  final Color color;
  final double opacity;
  const _Blob({required this.diameter, required this.color, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withValues(alpha: opacity),
            color.withValues(alpha: opacity * 0.4),
            Colors.transparent,
          ],
          stops: const [0.0, 0.4, 1.0],
        ),
      ),
    );
  }
}
