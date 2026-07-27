import 'package:flutter/material.dart';
import 'floating_dock.dart';
import 'palette_provider.dart';

class BottomBar extends StatelessWidget {
  final bool isDark;
  final int selectedDockIndex;
  final ValueChanged<int> onDockSelected;
  final VoidCallback onThemeToggle;
  final VoidCallback onAddTap;

  const BottomBar({
    super.key,
    required this.isDark,
    required this.selectedDockIndex,
    required this.onDockSelected,
    required this.onThemeToggle,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: FloatingDock(
                  selectedIndex: selectedDockIndex,
                  onSelected: onDockSelected,
                  onThemeToggle: onThemeToggle,
                  isDark: isDark,
                ),
              ),
              const SizedBox(width: 12),
              Transform.translate(
                offset: const Offset(0, -2),
                child: Builder(
                  builder: (context) {
                    final accent = PaletteProvider.of(context);
                    return GestureDetector(
                      onTap: onAddTap,
                      child: Container(
                        width: 63,
                        height: 63,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: accent,
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.25),
                              blurRadius: 16,
                              spreadRadius: 2,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.add_rounded,
                          size: 26,
                          color: Colors.white,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
