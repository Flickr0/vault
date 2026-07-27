import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import '../models/vault_item.dart';
import '../theme/app_theme.dart';
import 'card_patterns.dart';

class CardExpansion extends StatefulWidget {
  final VaultItem item;
  final Rect cardRect;
  final VoidCallback onDismiss;
  final bool isDark;

  const CardExpansion({
    super.key,
    required this.item,
    required this.cardRect,
    required this.onDismiss,
    required this.isDark,
  });

  @override
  State<CardExpansion> createState() => _CardExpansionState();
}

class _CardExpansionState extends State<CardExpansion>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  bool _obscured = true;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 550),
      vsync: this,
    );
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _dismiss() {
    _ctrl.reverse().then((_) {
      if (mounted) widget.onDismiss();
    });
  }

  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  double _extraOpacity(double t, int delayMs) {
    final offset = delayMs / 1000.0;
    final appear = 0.55 + offset;
    final range = 0.12;
    final start = appear - range;
    if (t >= appear) return 1.0;
    if (t <= start) return 0.0;
    return ((t - start) / range).clamp(0.0, 1.0);
  }

  double _extraSlide(double t, int delayMs, {double amount = 20.0}) {
    return (1.0 - _extraOpacity(t, delayMs)) * amount;
  }

  double _extraScale(double t, int delayMs, {double from = 0.90}) {
    return from + (1.0 - from) * _extraOpacity(t, delayMs);
  }

  static const _brandColorsDark = <String, (Color, Color, Color)>{
    'Google': (Color(0xFF1A2744), Color(0xFF1E2D4D), Color(0xFF4285F4)),
    'Spotify': (Color(0xFF123524), Color(0xFF1A4032), Color(0xFF1DB954)),
    'Netflix': (Color(0xFF3B1111), Color(0xFF4A1515), Color(0xFFE50914)),
    'Apple': (Color(0xFF1C2127), Color(0xFF242A31), Color(0xFFA2AAAD)),
    'Paypal': (Color(0xFF0D2240), Color(0xFF122B4D), Color(0xFF0070E0)),
    'GitHub': (Color(0xFF1E1640), Color(0xFF251C50), Color(0xFF6E40C9)),
    'Discord': (Color(0xFF1E2245), Color(0xFF252950), Color(0xFF5865F2)),
    'Dropbox': (Color(0xFF0D2240), Color(0xFF102A4D), Color(0xFF0061FF)),
  };

  static const _brandColorsLight = <String, (Color, Color, Color)>{
    'Google': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF4285F4)),
    'Spotify': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF1DB954)),
    'Netflix': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFFE50914)),
    'Apple': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFFA2AAAD)),
    'Paypal': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF0070E0)),
    'GitHub': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF6E40C9)),
    'Discord': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF5865F2)),
    'Dropbox': (Color(0xFFFFFFFF), Color(0xFFF7F7F9), Color(0xFF0061FF)),
  };

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    final sW = widget.cardRect.width;
    final sH = widget.cardRect.height;
    final eW = screen.width * 0.86;
    final eH = screen.height * 0.78;
    final eL = (screen.width - eW) / 2;
    final eT = 70.0;

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, _) {
        final t = Curves.easeOutCubic.transform(_ctrl.value);
        final isDark = widget.isDark;
        final borderColor = isDark ? AppColors.borderDark : AppColors.border;
        final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
        final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

        final brandMap = isDark ? _brandColorsDark : _brandColorsLight;
        final colors = brandMap[widget.item.name];
        final bgBase = colors?.$1 ?? (isDark ? const Color(0xFF1C1D24) : Colors.white);
        final bgTop = colors?.$2 ?? (isDark ? const Color(0xFF23242B) : const Color(0xFFF7F7F9));
        final accent = colors?.$3 ?? widget.item.accentColor;

        final pattern = patternForName(widget.item.name);

        final cL = _lerp(widget.cardRect.left, eL, t);
        final cT = _lerp(widget.cardRect.top, eT, t);
        final cW = _lerp(sW, eW, t);
        final cH = _lerp(sH, eH, t);
        final shadowBlur = _lerp(30.0, 80.0, t);
        final shadowOffset = _lerp(16.0, 12.0, t);

        final op0 = _extraOpacity(t, 0);
        final op1 = _extraOpacity(t, 40);
        final op2 = _extraOpacity(t, 70);
        final op3 = _extraOpacity(t, 90);
        final op6 = _extraOpacity(t, 180);
        final sl1 = _extraSlide(t, 40, amount: 20.0);
        final sl4 = _extraSlide(t, 120, amount: 16.0);
        final sl5 = _extraSlide(t, 150, amount: 16.0);
        final sl6 = _extraSlide(t, 180, amount: 20.0);
        final chipScale = _extraScale(t, 90, from: 0.90);

        return Stack(
          children: [
            GestureDetector(
              onTap: _dismiss,
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 40 * _ctrl.value,
                  sigmaY: 40 * _ctrl.value,
                ),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.4 * _ctrl.value),
                ),
              ),
            ),
            Positioned(
              left: cL,
              top: cT,
              width: cW,
              height: cH,
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
                        blurRadius: shadowBlur,
                        offset: Offset(0, shadowOffset),
                      ),
                      if (isDark)
                        BoxShadow(
                          color: accent.withValues(alpha: 0.06),
                          blurRadius: 80,
                          spreadRadius: -20,
                        ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(34),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [bgBase, bgTop],
                              stops: const [0.0, 0.7],
                            ),
                          ),
                        ),
                        Positioned(
                          top: _lerp(-60, -80, t),
                          right: _lerp(-60, -80, t),
                          child: Container(
                            width: _lerp(200, 220, t),
                            height: _lerp(200, 220, t),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: accent.withValues(alpha: isDark ? 0.12 : 0.14),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: _lerp(-40, -60, t),
                          left: _lerp(-40, -60, t),
                          child: Container(
                            width: _lerp(160, 180, t),
                            height: _lerp(160, 180, t),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: accent.withValues(alpha: isDark ? 0.5 : 0.14),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: CustomPaint(
                            painter: CardPatternPainter(
                              pattern: pattern,
                              color: accent.withValues(alpha: isDark ? 0.16 : 0.14),
                            ),
                          ),
                        ),

                        // ── Logo (centered at top) ──
                        Positioned(
                          left: 0,
                          right: 0,
                          top: _lerp(sH * 0.35, 32, t),
                          child: Opacity(
                            opacity: op0,
                            child: Transform.translate(
                              offset: Offset(0, sl1),
                              child: Center(
                                child: Transform.scale(
                                  scale: _lerp(0.95, 1.0, t),
                                  child: _ExpandedLogo(itemName: widget.item.name, size: 52, isDark: isDark),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // ── Title + Username (centered, below logo) ──
                        Positioned(
                          left: 24,
                          right: 24,
                          top: _lerp(sH * 0.35 + 72, 96, t),
                          child: Opacity(
                            opacity: op0,
                            child: Transform.translate(
                              offset: Offset(0, sl1),
                              child: Column(
                                children: [
                                  Text(
                                    widget.item.name,
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: -0.6,
                                      color: primaryText,
                                      height: 1.0,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    widget.item.username,
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      color: secondaryText,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // ── Security chip (subtle, below title) ──
                        Positioned(
                          left: 0,
                          right: 0,
                          top: _lerp(sH * 0.35 + 150, 152, t),
                          child: Center(
                            child: Opacity(
                              opacity: op1,
                              child: Transform.scale(
                                scale: chipScale,
                                child: _SecurityChip(isDark: isDark),
                              ),
                            ),
                          ),
                        ),

                        // ── Password field ──
                        Positioned(
                          left: 20,
                          right: 20,
                          top: _lerp(sH, 192, t.clamp(0.0, 1.0)),
                          child: Opacity(
                            opacity: op2,
                            child: Transform.translate(
                              offset: Offset(0, sl4),
                              child: _PasswordField(
                                item: widget.item,
                                isDark: isDark,
                                obscured: _obscured,
                                onToggle: () => setState(() => _obscured = !_obscured),
                                surfaceColor: bgBase,
                                borderColor: borderColor,
                                primaryText: primaryText,
                                secondaryText: secondaryText,
                              ),
                            ),
                          ),
                        ),

                        // ── Info cards grid ──
                        Positioned(
                          left: 20,
                          right: 20,
                          top: _lerp(sH, 272, t.clamp(0.0, 1.0)),
                          child: Opacity(
                            opacity: op3,
                            child: Transform.translate(
                              offset: Offset(0, sl5),
                              child: _InfoGrid(
                                item: widget.item,
                                primaryText: primaryText,
                                secondaryText: secondaryText,
                                borderColor: borderColor,
                                isDark: isDark,
                                animProgress: op3,
                              ),
                            ),
                          ),
                        ),

                        // ── Action buttons ──
                        Positioned(
                          bottom: 24,
                          left: 20,
                          right: 20,
                          child: Opacity(
                            opacity: op6,
                            child: Transform.translate(
                              offset: Offset(0, sl6),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _PillBtn(
                                      label: 'Edit',
                                      icon: Icons.edit_outlined,
                                      isDark: isDark,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _PillBtn(
                                      label: 'Share',
                                      icon: Icons.share_outlined,
                                      isDark: isDark,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: _PillBtn(
                                      label: 'Delete',
                                      icon: Icons.delete_outline_rounded,
                                      isDark: isDark,
                                      danger: true,
                                    ),
                                  ),
                                ],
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
          ],
        );
      },
    );
  }
}

class _ExpandedLogo extends StatelessWidget {
  final String itemName;
  final double size;
  final bool isDark;

  const _ExpandedLogo({required this.itemName, this.size = 60, required this.isDark});

  static String _getLogoPath(String name, bool isDark) {
    if (name == 'Apple') return isDark ? 'assets/Apple_logo.svg' : 'assets/apple_black.svg';
    return _logos[name] ?? '';
  }

  static const _logos = <String, String>{
    'Spotify': 'assets/spotify.svg',
    'GitHub': 'assets/github.svg',
    'Discord': 'assets/discord.svg',
    'Paypal': 'assets/paypal.svg',
    'Dropbox': 'assets/dropbox.svg',
    'Google': 'assets/google-icon.svg',
    'Netflix': 'assets/netflix.svg',
  };

  static const _scales = <String, double>{
    'Apple': 0.82,
    'Dropbox': 0.86,
    'Netflix': 0.88,
    'Paypal': 0.90,
    'Discord': 0.90,
    'GitHub': 0.92,
    'Spotify': 0.94,
    'Google': 1.00,
  };

  @override
  Widget build(BuildContext context) {
    final path = _getLogoPath(itemName, isDark);
    if (path.isEmpty) return const SizedBox.shrink();

    final scale = _scales[itemName] ?? 1.0;

    return SizedBox(
      width: size,
      height: size,
      child: Transform.scale(
        scale: scale,
        child: SvgPicture.asset(
          path,
          width: size,
          height: size,
          fit: BoxFit.contain,
          alignment: Alignment.center,
          allowDrawingOutsideViewBox: true,
          clipBehavior: Clip.none,
        ),
      ),
    );
  }
}

class _SecurityChip extends StatelessWidget {
  final bool isDark;

  const _SecurityChip({required this.isDark});

  @override
  Widget build(BuildContext context) {
    final bg = isDark
        ? AppColors.elevatedCardDark.withValues(alpha: 0.5)
        : AppColors.badgeBg.withValues(alpha: 0.6);
    final text = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    final borderColor = isDark
        ? AppColors.borderDark.withValues(alpha: 0.4)
        : AppColors.border.withValues(alpha: 0.4);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: ShapeDecoration(
        color: bg,
        shape: StadiumBorder(
          side: BorderSide(
            color: borderColor,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.lock_outline, size: 11, color: text.withValues(alpha: 0.7)),
          const SizedBox(width: 5),
          Text(
            'AES-256  ·  Protected',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
              color: text.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _PasswordField extends StatelessWidget {
  final VaultItem item;
  final bool isDark;
  final bool obscured;
  final VoidCallback onToggle;
  final Color surfaceColor;
  final Color borderColor;
  final Color primaryText;
  final Color secondaryText;

  const _PasswordField({
    required this.item,
    required this.isDark,
    required this.obscured,
    required this.onToggle,
    required this.surfaceColor,
    required this.borderColor,
    required this.primaryText,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: const ShapeBorderClipper(shape: StadiumBorder()),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          decoration: ShapeDecoration(
            color: isDark
                ? AppColors.elevatedCardDark.withValues(alpha: 0.6)
                : AppColors.secondarySurface,
            shape: StadiumBorder(
              side: BorderSide(
                color: borderColor.withValues(alpha: 0.5),
                width: 0.5,
              ),
            ),
          ),
          child: Row(
            children: [
              Icon(Icons.lock_outline_rounded, size: 17, color: secondaryText),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  obscured ? '•' * item.password.length : item.password,
                  style: TextStyle(
                    fontSize: obscured ? 20 : 15,
                    fontWeight: FontWeight.w500,
                    letterSpacing: obscured ? 3.0 : 0.3,
                    color: primaryText,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onToggle,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    obscured ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                    size: 17,
                    color: secondaryText,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: item.password));
                },
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(Icons.copy_rounded, size: 17, color: secondaryText),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  final VaultItem item;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;
  final bool isDark;
  final double animProgress;

  const _InfoGrid({
    required this.item,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
    required this.isDark,
    this.animProgress = 1.0,
  });

  double _cardOpacity(int index) {
    final start = index * 0.06;
    final end = start + 0.25;
    if (animProgress >= end) return 1.0;
    if (animProgress <= start) return 0.0;
    return ((animProgress - start) / (end - start)).clamp(0.0, 1.0);
  }

  double _cardSlide(int index) {
    return (1.0 - _cardOpacity(index)) * 10.0;
  }

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark
        ? AppColors.elevatedCardDark.withValues(alpha: 0.45)
        : AppColors.secondarySurface.withValues(alpha: 0.7);
    final cardBorder = isDark
        ? AppColors.borderDark.withValues(alpha: 0.35)
        : AppColors.border.withValues(alpha: 0.6);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _InfoCard(
                icon: Icons.access_time_rounded,
                label: 'Last Updated',
                value: item.lastUpdated,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(0),
                slide: _cardSlide(0),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _InfoCard(
                icon: Icons.category_outlined,
                label: 'Category',
                value: item.category,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(1),
                slide: _cardSlide(1),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _InfoCard(
                icon: Icons.devices_outlined,
                label: 'Devices',
                value: item.devices,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(2),
                slide: _cardSlide(2),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _InfoCard(
                icon: Icons.shield_outlined,
                label: 'Security',
                value: item.security,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(3),
                slide: _cardSlide(3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _InfoCard(
                icon: Icons.calendar_today_outlined,
                label: 'Created',
                value: item.lastUpdated,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(4),
                slide: _cardSlide(4),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _InfoCard(
                icon: Icons.sync_outlined,
                label: 'Last Used',
                value: item.lastUsed,
                primaryText: primaryText,
                secondaryText: secondaryText,
                cardBg: cardBg,
                cardBorder: cardBorder,
                opacity: _cardOpacity(5),
                slide: _cardSlide(5),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color primaryText;
  final Color secondaryText;
  final Color cardBg;
  final Color cardBorder;
  final double opacity;
  final double slide;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.primaryText,
    required this.secondaryText,
    required this.cardBg,
    required this.cardBorder,
    required this.opacity,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, slide),
      child: Opacity(
        opacity: opacity,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: cardBorder,
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 16,
                color: secondaryText.withValues(alpha: 0.6),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.2,
                        color: secondaryText.withValues(alpha: 0.6),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: primaryText,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillBtn extends StatefulWidget {
  final String label;
  final IconData icon;
  final bool isDark;
  final bool danger;

  const _PillBtn({required this.label, required this.icon, required this.isDark, this.danger = false});

  @override
  State<_PillBtn> createState() => _PillBtnState();
}

class _PillBtnState extends State<_PillBtn> with SingleTickerProviderStateMixin {
  late AnimationController _pressCtrl;
  late Animation<double> _pressAnim;

  @override
  void initState() {
    super.initState();
    _pressCtrl = AnimationController(duration: const Duration(milliseconds: 100), vsync: this);
    _pressAnim = Tween(begin: 1.0, end: 0.93).animate(
      CurvedAnimation(parent: _pressCtrl, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final surfaceColor = isDark ? AppColors.surfaceDark : AppColors.secondarySurface;
    final borderColor = isDark ? AppColors.borderDark : AppColors.border;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;
    final color = widget.danger ? AppColors.accent : secondaryText;

    return GestureDetector(
      onTapDown: (_) => _pressCtrl.forward(),
      onTapUp: (_) => _pressCtrl.reverse(),
      onTapCancel: () => _pressCtrl.reverse(),
      child: AnimatedBuilder(
        animation: _pressAnim,
        builder: (context, child) => Transform.scale(scale: _pressAnim.value, child: child),
        child: ClipPath(
          clipper: const ShapeBorderClipper(shape: StadiumBorder()),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              height: 44,
              decoration: ShapeDecoration(
                color: widget.danger
                    ? AppColors.accent.withValues(alpha: 0.10)
                    : (isDark ? AppColors.elevatedCardDark : surfaceColor),
                shape: StadiumBorder(
                  side: BorderSide(
                    color: widget.danger
                        ? AppColors.accent.withValues(alpha: 0.20)
                        : borderColor.withValues(alpha: 0.5),
                    width: 0.5,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(widget.icon, size: 15, color: color),
                  const SizedBox(width: 6),
                  Text(widget.label, style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: color,
                  )),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
