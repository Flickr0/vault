import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'palette_provider.dart';

class GlassSearchBar extends StatelessWidget {
  final bool isDark;

  const GlassSearchBar({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final accent = PaletteProvider.of(context);

    return ClipPath(
      clipper: const ShapeBorderClipper(shape: StadiumBorder()),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: SizedBox(
          height: 52,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            decoration: ShapeDecoration(
              color: isDark
                  ? Color.lerp(const Color(0xFF181A22), accent, 0.08)!
                  : Colors.white.withValues(alpha: 0.92),
              shape: StadiumBorder(
                side: BorderSide(
                  color: isDark
                      ? accent.withValues(alpha: 0.15)
                      : AppColors.border,
                  width: 1,
                ),
              ),
              shadows: [
                BoxShadow(
                  color: isDark
                      ? accent.withValues(alpha: 0.08)
                      : Colors.black.withValues(alpha: 0.06),
                  blurRadius: isDark ? 20 : 12,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.04)
                      : Colors.white.withValues(alpha: 0.8),
                  blurRadius: 1,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, size: 19, color: accent.withValues(alpha: 0.80)),
                  const SizedBox(width: 10),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Search vault',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -0.1,
                        color: isDark ? AppColors.textPlaceholderDark : AppColors.textSecondary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.mic_none_rounded, size: 17, color: accent.withValues(alpha: 0.65)),
                  const SizedBox(width: 2),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
