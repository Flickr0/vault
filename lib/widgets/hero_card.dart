import 'package:flutter/material.dart';
import '../models/vault_item.dart';
import '../theme/app_theme.dart';
import 'card_patterns.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HeroCard extends StatefulWidget {
  final VaultItem item;
  final bool isDark;
  final double activeProgress;
  final int index;
  final VoidCallback? onTap;

  const HeroCard({
    super.key,
    required this.item,
    required this.isDark,
    this.activeProgress = 0.0,
    this.index = 0,
    this.onTap,
  });

  @override
  State<HeroCard> createState() => _HeroCardState();
}

class _HeroCardState extends State<HeroCard> with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  void _onTapDown(TapDownDetails _) {
    setState(() => _isPressed = true);
  }

  void _onTapUp(TapUpDetails _) {
    setState(() => _isPressed = false);
    widget.onTap?.call();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isDark = widget.isDark;
    final ap = widget.activeProgress;

    final brandMap = isDark ? _brandColorsDark : _brandColorsLight;
    final colors = brandMap[item.name];
    final bgBase = colors?.$1 ?? (isDark ? const Color(0xFF1C1D24) : Colors.white);
    final bgTop = colors?.$2 ?? (isDark ? const Color(0xFF23242B) : const Color(0xFFF7F7F9));
    final accent = colors?.$3 ?? AppColors.accent;

    const patterns = CardPattern.values;
    final pattern = patterns[widget.index % patterns.length];

    final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimary;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondary;

    final iconScale = 0.6 + (ap * 0.4);
    final titleOffset = 8.0 - (ap * 8.0);

    final pressedScale = _isPressed ? 0.96 : 1.0;
    final totalScale = pressedScale;

    return Transform.scale(
      scale: totalScale,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        child: Container(
          width: 310,
          height: 380,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(34),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.45 : 0.18),
                blurRadius: isDark ? 50 : 40,
                offset: const Offset(0, 16),
                spreadRadius: isDark ? -6 : 0,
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
                  top: -60,
                  right: -60,
                  child: Container(
                    width: 200,
                    height: 200,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: isDark ? 0.12 : 0.14),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -40,
                  left: -40,
                  child: Container(
                    width: 160,
                    height: 160,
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
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Transform.scale(
                        scale: iconScale,
                        alignment: Alignment.centerLeft,
                        child: _BrandLogo(itemName: item.name, isDark: isDark),
                      ),
                      const SizedBox(height: 20),
                      Transform.translate(
                        offset: Offset(0, titleOffset),
                        child: Text(
                          item.name,
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1.0,
                            color: primaryText,
                            height: 1.0,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Transform.translate(
                        offset: Offset(0, titleOffset * 0.5),
                        child: Text(
                          item.username,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: secondaryText.withValues(alpha: isDark ? 0.7 : 1.0),
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          _PasswordDots(isDark: isDark),
                          const Spacer(),
                          _TimeAgo(item: item, isDark: isDark),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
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
}

class _BrandLogo extends StatelessWidget {
  final String itemName;
  final bool isDark;
  const _BrandLogo({required this.itemName, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final path = _getSvgPath(itemName, isDark);
    if (path.isNotEmpty) {
      return SvgPicture.asset(
        path,
        width: 44,
        height: 44,
        fit: BoxFit.contain,
      );
    }

    final icon = _iconData[itemName] ?? Icons.lock_outline;
    final color = _iconColors[itemName] ?? Colors.white;
    return Icon(icon, size: 44, color: color);
  }

  static String _getSvgPath(String name, bool isDark) {
    if (name == 'Apple') return isDark ? 'assets/Apple_logo.svg' : 'assets/apple_black.svg';
    return _svgPaths[name] ?? '';
  }

  static const _svgPaths = <String, String>{
    'Spotify': 'assets/spotify.svg',
    'GitHub': 'assets/github.svg',
    'Discord': 'assets/discord.svg',
    'Paypal': 'assets/paypal.svg',
    'Dropbox': 'assets/dropbox.svg',
    'Google': 'assets/google-icon.svg',
    'Netflix': 'assets/netflix.svg',
  };

  static const _iconData = <String, IconData>{
    'Netflix': Icons.play_circle_outline_rounded,
    'GitHub': Icons.code_rounded,
    'Discord': Icons.forum_rounded,
    'PayPal': Icons.account_balance_wallet_rounded,
    'Dropbox': Icons.cloud_upload_rounded,
    'Spotify': Icons.music_note_rounded,
    'Apple': Icons.phone_iphone_rounded,
    'Google': Icons.g_mobiledata_rounded,
  };

  static const _iconColors = <String, Color>{
    'Spotify': Color(0xFF1DB954),
    'Netflix': Color(0xFFE50914),
    'GitHub': Color(0xFFFFFFFF),
    'Discord': Color(0xFF5865F2),
    'PayPal': Color(0xFF0070E0),
    'Dropbox': Color(0xFF0061FF),
    'Apple': Color(0xFFA2AAAD),
    'Google': Color(0xFF4285F4),
  };
}

class _PasswordDots extends StatelessWidget {
  final bool isDark;
  const _PasswordDots({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        3,
        (i) => Container(
          margin: const EdgeInsets.only(right: 6),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark
                ? Colors.white.withValues(alpha: [0.35, 0.25, 0.18][i])
                : Colors.black.withValues(alpha: [0.45, 0.30, 0.20][i]),
          ),
        ),
      ),
    );
  }
}

class _TimeAgo extends StatelessWidget {
  final VaultItem item;
  final bool isDark;
  const _TimeAgo({required this.item, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Text(
      item.lastUsed,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: isDark
            ? AppColors.textSecondaryDark.withValues(alpha: 0.6)
            : AppColors.textSecondary,
        letterSpacing: 0.2,
      ),
    );
  }
}
