import 'package:flutter/material.dart';
import '../models/vault_item.dart';
import 'hero_card.dart';

class VaultCarousel extends StatelessWidget {
  final PageController controller;
  final bool isDark;
  final int currentCardIndex;
  final double safePage;
  final GlobalKey? cardKey;
  final VoidCallback? onCardTap;
  final ValueChanged<int> onPageChanged;

  const VaultCarousel({
    super.key,
    required this.controller,
    required this.isDark,
    required this.currentCardIndex,
    required this.safePage,
    this.cardKey,
    this.onCardTap,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 80),
      child: PageView.builder(
        controller: controller,
        physics: const _SoftPageScrollPhysics(),
        itemCount: vaultItems.length,
        onPageChanged: onPageChanged,
        itemBuilder: (context, index) {
          final rawDist = (index - safePage).abs();
          final t = rawDist.clamp(0.0, 1.0);
          final activeProgress = (1.0 - rawDist).clamp(0.0, 1.0);
          final isSelected = index == currentCardIndex;

          final scale = 1.0 - t * 0.06;
          final translateY = -14.0 + 24.0 * t;
          final opacity = 1.0 - t * 0.15;
          return Center(
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..translateByDouble(0.0, translateY, 0.0, 1.0)
                ..scaleByDouble(scale, scale, 1.0, 1.0),
              child: Opacity(
                opacity: opacity,
                child: HeroCard(
                  key: isSelected ? cardKey : null,
                  item: vaultItems[index],
                  isDark: isDark,
                  index: index,
                  activeProgress: activeProgress,
                  onTap: isSelected ? onCardTap : null,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SoftPageScrollPhysics extends PageScrollPhysics {
  const _SoftPageScrollPhysics({super.parent});

  @override
  _SoftPageScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return _SoftPageScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  SpringDescription get spring => const SpringDescription(
    mass: 1.0,
    stiffness: 100.0,
    damping: 20.0,
  );
}
