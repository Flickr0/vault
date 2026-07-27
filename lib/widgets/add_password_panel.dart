import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'palette_provider.dart';

class AddPasswordPanel extends StatefulWidget {
  final VoidCallback onDismiss;
  final bool isDark;

  const AddPasswordPanel({
    super.key,
    required this.onDismiss,
    required this.isDark,
  });

  @override
  State<AddPasswordPanel> createState() => _AddPasswordPanelState();
}

class _AddPasswordPanelState extends State<AddPasswordPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _blurAnim;

  final _serviceCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String _selectedCategory = 'Personal';
  int _focusedField = -1;

  static const _categories = ['Personal', 'Work', 'Social', 'Finance'];
  static const _catIcons = [
    Icons.person_outline_rounded,
    Icons.work_outline_rounded,
    Icons.tag_rounded,
    Icons.account_balance_wallet_outlined,
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _blurAnim = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: const Interval(0.0, 0.5)),
    );

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _serviceCtrl.dispose();
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _dismiss() {
    _ctrl.reverse().then((_) => widget.onDismiss());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final accent = PaletteProvider.of(context);
    final surfaceColor = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) {
        final t = _ctrl.value;
        final fadeIn = Curves.easeOut.transform(t.clamp(0.0, 0.4)) / 0.4;
        final scaleIn = 0.94 + (0.06 * Curves.easeOutBack.transform(t.clamp(0.0, 0.5)) / 0.5);
        final stagger1 = Curves.easeOut.transform((t - 0.08).clamp(0.0, 0.4)) / 0.4;
        final stagger2 = Curves.easeOut.transform((t - 0.14).clamp(0.0, 0.4)) / 0.4;
        final stagger3 = Curves.easeOut.transform((t - 0.20).clamp(0.0, 0.4)) / 0.4;
        final stagger4 = Curves.easeOut.transform((t - 0.26).clamp(0.0, 0.4)) / 0.4;
        final stagger5 = Curves.easeOut.transform((t - 0.32).clamp(0.0, 0.4)) / 0.4;

        return Stack(
          children: [
            GestureDetector(
              onTap: _dismiss,
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 40 * _blurAnim.value,
                  sigmaY: 40 * _blurAnim.value,
                ),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.4 * _blurAnim.value),
                ),
              ),
            ),
            Center(
              child: Transform.scale(
                scale: scaleIn.clamp(0.94, 1.0),
                child: Opacity(
                  opacity: fadeIn.clamp(0.0, 1.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(34),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
                      child: Container(
                        width: 340,
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(34),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.08),
                            width: 0.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.06),
                              blurRadius: 80,
                              spreadRadius: -20,
                            ),
                            BoxShadow(
                              color: Colors.black.withValues(alpha: isDark ? 0.5 : 0.12),
                              blurRadius: 60,
                              offset: const Offset(0, 20),
                              spreadRadius: -8,
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 22),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 22),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: _dismiss,
                                    child: Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isDark
                                            ? Colors.white.withValues(alpha: 0.06)
                                            : Colors.black.withValues(alpha: 0.04),
                                      ),
                                      child: Icon(Icons.close_rounded, size: 20, color: secondaryText),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text('New Password', style: TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -0.2,
                                    color: primaryText,
                                  )),
                                  const Spacer(),
                                  const SizedBox(width: 44),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 22),
                              child: Column(
                                children: [
                                  Opacity(
                                    opacity: stagger1.clamp(0.0, 1.0),
                                    child: Transform.translate(
                                      offset: Offset(0, 12 * (1 - stagger1.clamp(0.0, 1.0))),
                                      child: _PillField(
                                        controller: _serviceCtrl,
                                        label: 'Service',
                                        icon: Icons.language_rounded,
                                        isDark: isDark,
                                        accent: accent,
                                        isFocused: _focusedField == 0,
                                        onFocus: () => setState(() => _focusedField = 0),
                                        onBlur: () => setState(() => _focusedField = -1),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Opacity(
                                    opacity: stagger2.clamp(0.0, 1.0),
                                    child: Transform.translate(
                                      offset: Offset(0, 12 * (1 - stagger2.clamp(0.0, 1.0))),
                                      child: _PillField(
                                        controller: _usernameCtrl,
                                        label: 'Username',
                                        icon: Icons.person_outline_rounded,
                                        isDark: isDark,
                                        accent: accent,
                                        isFocused: _focusedField == 1,
                                        onFocus: () => setState(() => _focusedField = 1),
                                        onBlur: () => setState(() => _focusedField = -1),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  Opacity(
                                    opacity: stagger3.clamp(0.0, 1.0),
                                    child: Transform.translate(
                                      offset: Offset(0, 12 * (1 - stagger3.clamp(0.0, 1.0))),
                                      child: _PillField(
                                        controller: _passwordCtrl,
                                        label: 'Password',
                                        icon: Icons.lock_outline_rounded,
                                        isDark: isDark,
                                        accent: accent,
                                        isPassword: true,
                                        isFocused: _focusedField == 2,
                                        onFocus: () => setState(() => _focusedField = 2),
                                        onBlur: () => setState(() => _focusedField = -1),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 18),
                            Opacity(
                              opacity: stagger4.clamp(0.0, 1.0),
                              child: Transform.translate(
                                offset: Offset(0, 12 * (1 - stagger4.clamp(0.0, 1.0))),
                                child: SizedBox(
                                  height: 42,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.symmetric(horizontal: 22),
                                    itemCount: _categories.length,
                                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                                    itemBuilder: (context, index) {
                                      final cat = _categories[index];
                                      final isSelected = _selectedCategory == cat;
                                      return GestureDetector(
                                        onTap: () => setState(() => _selectedCategory = cat),
                                        child: AnimatedContainer(
                                          duration: const Duration(milliseconds: 220),
                                          curve: Curves.easeOutCubic,
                                          padding: const EdgeInsets.symmetric(horizontal: 14),
                                          decoration: BoxDecoration(
                                            color: isSelected ? accent : Colors.transparent,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                _catIcons[index],
                                                size: 14,
                                                color: isSelected ? Colors.white : secondaryText.withValues(alpha: 0.65),
                                              ),
                                              const SizedBox(width: 6),
                                              Text(
                                                cat,
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                  color: isSelected ? Colors.white : secondaryText.withValues(alpha: 0.65),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            Opacity(
                              opacity: stagger5.clamp(0.0, 1.0),
                              child: Transform.translate(
                                offset: Offset(0, 12 * (1 - stagger5.clamp(0.0, 1.0))),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 22),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: _dismiss,
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(22),
                                            child: BackdropFilter(
                                              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                                              child: Container(
                                                height: 58,
                                                decoration: BoxDecoration(
                                                  color: isDark
                                                      ? Colors.white.withValues(alpha: 0.05)
                                                      : Colors.black.withValues(alpha: 0.03),
                                                  borderRadius: BorderRadius.circular(22),
                                                  border: Border.all(
                                                    color: isDark
                                                        ? Colors.white.withValues(alpha: 0.08)
                                                        : Colors.black.withValues(alpha: 0.06),
                                                    width: 0.5,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: Text('Cancel', style: TextStyle(
                                                    fontSize: 15,
                                                    fontWeight: FontWeight.w500,
                                                    color: secondaryText,
                                                  )),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: GestureDetector(
                                          onTap: _dismiss,
                                          child: Container(
                                            height: 58,
                                            decoration: BoxDecoration(
                                              color: accent,
                                              borderRadius: BorderRadius.circular(22),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: accent.withValues(alpha: 0.25),
                                                  blurRadius: 16,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            child: Center(
                                              child: Text('Save', style: TextStyle(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              )),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PillField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final bool isDark;
  final Color accent;
  final bool isPassword;
  final bool isFocused;
  final VoidCallback onFocus;
  final VoidCallback onBlur;

  const _PillField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.isDark,
    required this.accent,
    this.isPassword = false,
    this.isFocused = false,
    required this.onFocus,
    required this.onBlur,
  });

  @override
  Widget build(BuildContext context) {
    final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.04)
                : Colors.black.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: isFocused
                  ? accent.withValues(alpha: 0.4)
                  : (isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : Colors.black.withValues(alpha: 0.06)),
              width: isFocused ? 1 : 0.5,
            ),
            boxShadow: isFocused
                ? [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.1),
                      blurRadius: 20,
                      spreadRadius: -4,
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: isFocused ? accent : secondaryText),
              const SizedBox(width: 12),
              Expanded(
                child: Focus(
                  onFocusChange: (hasFocus) {
                    if (hasFocus) onFocus();
                    if (!hasFocus) onBlur();
                  },
                  child: TextField(
                    controller: controller,
                    obscureText: isPassword,
                    style: TextStyle(
                      fontSize: 15,
                      color: primaryText,
                      fontWeight: FontWeight.w400,
                    ),
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: label,
                      hintStyle: TextStyle(
                        color: secondaryText.withValues(alpha: 0.5),
                        fontSize: 15,
                      ),
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
