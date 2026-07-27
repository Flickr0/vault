import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'palette_provider.dart';
import 'category_pills.dart';

class HomeHeader extends StatelessWidget {
  final bool isDark;
  final int selectedCategory;
  final ValueChanged<int> onCategorySelected;
  final double safePage;
  final VoidCallback? onSearchTap;

  const HomeHeader({
    super.key,
    required this.isDark,
    required this.selectedCategory,
    required this.onCategorySelected,
    required this.safePage,
    this.onSearchTap,
  });

  @override
  Widget build(BuildContext context) {
    final primaryText = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryText = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 2),
          Text(
            'Good Evening',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
              color: secondaryText,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('Your ', style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.4,
                color: primaryText,
                height: 0.98,
              )),
              Text('Enclave', style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.4,
                color: PaletteProvider.computeAccent(safePage),
                height: 0.98,
              )),
              const Spacer(),
              GestureDetector(
                onTap: onSearchTap,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Icon(
                    Icons.search_rounded,
                    size: 24,
                    color: secondaryText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          CategoryPills(
            selectedIndex: selectedCategory,
            onSelected: onCategorySelected,
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}
