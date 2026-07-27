import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'palette_provider.dart';

class FloatingDock extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final VoidCallback? onThemeToggle;
  final bool isDark;

  const FloatingDock({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    this.onThemeToggle,
    this.isDark = true,
  });

  @override
  Widget build(BuildContext context) {
    final accent = PaletteProvider.of(context);

    return ClipPath(
      clipper: const ShapeBorderClipper(shape: StadiumBorder()),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: SizedBox(
              height: 70,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                decoration: ShapeDecoration(
                  gradient: isDark
                      ? LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color.lerp(const Color(0xFF252A33), accent, 0.06)!,
                            Color.lerp(const Color(0xFF1B1F27), accent, 0.03)!,
                          ],
                        )
                      : const LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white,
                            Color(0xFFF5F5F5),
                          ],
                        ),
                  shape: StadiumBorder(
                    side: BorderSide(
                      color: isDark
                          ? accent.withValues(alpha: 0.10)
                          : AppColors.border,
                      width: 1.0,
                    ),
                  ),
                  shadows: [
                    BoxShadow(
                      color: isDark
                          ? accent.withValues(alpha: 0.10)
                          : Colors.black.withValues(alpha: 0.06),
                      blurRadius: isDark ? 32 : 12,
                      offset: Offset(0, isDark ? 12 : 4),
                    ),
                    BoxShadow(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : Colors.white.withValues(alpha: 0.8),
                      blurRadius: 1,
                      offset: const Offset(0, -1),
                    ),
                  ],
                ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => onSelected(0),
                      child: Center(
                        child: Container(
                          height: 48,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: const BorderRadius.all(Radius.circular(24)),
                          ),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.lock_outline, size: 20, color: Colors.white),
                                SizedBox(width: 8),
                                Text(
                                  'Vault',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.2,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: GestureDetector(
                        onTap: () => onThemeToggle?.call(),
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Center(
                            child: Icon(
                              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                              size: 21,
                              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: GestureDetector(
                        onTap: () => onSelected(3),
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Center(
                            child: Icon(
                              Icons.person_outline_rounded,
                              size: 21,
                              color: selectedIndex == 3
                                  ? accent
                                  : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
