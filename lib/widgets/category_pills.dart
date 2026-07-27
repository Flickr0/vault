import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'palette_provider.dart';

class CategoryPills extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final bool isDark;

  const CategoryPills({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.isDark,
  });

  static const _labels = ['All', 'Work', 'Social', 'Finance'];
  static const _icons = [
    Icons.dashboard_rounded,
    Icons.work_outline_rounded,
    Icons.person_outline_rounded,
    Icons.account_balance_wallet_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final accent = PaletteProvider.of(context);
    final inactiveColor = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondary;

    return ClipRRect(
      borderRadius: BorderRadius.circular(34),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.surfaceDark.withValues(alpha: 0.85)
                : Colors.white.withValues(alpha: 0.90),
            borderRadius: BorderRadius.circular(34),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.06),
              width: 0.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final totalWidth = constraints.maxWidth;
              final segmentWidth = totalWidth / _labels.length;
              const padding = 8.0;
              final platformWidth = segmentWidth - padding * 2;

              return GestureDetector(
                onTapUp: (details) {
                  final index = (details.localPosition.dx / segmentWidth).floor();
                  if (index >= 0 && index < _labels.length) {
                    onSelected(index);
                  }
                },
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment(
                          -1.0 + (selectedIndex * 2.0 / (_labels.length - 1)),
                          0,
                        ),
                        child: Container(
                          width: platformWidth,
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(26),
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.15),
                                blurRadius: 8,
                                spreadRadius: -1,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: List.generate(_labels.length, (index) {
                        final isSelected = index == selectedIndex;
                        return Expanded(
                          child: SizedBox(
                            height: double.infinity,
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    _icons[index],
                                    size: 20,
                                    color: isSelected
                                        ? Colors.white
                                        : inactiveColor.withValues(alpha: 0.65),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _labels[index],
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: isSelected
                                          ? Colors.white
                                          : inactiveColor.withValues(alpha: 0.65),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
