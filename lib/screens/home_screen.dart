import 'package:flutter/material.dart';
import '../models/vault_item.dart';
import '../theme/app_theme.dart';
import '../widgets/card_expansion.dart';
import '../widgets/add_password_panel.dart';
import '../widgets/security_tapes_background.dart';
import '../widgets/dynamic_background.dart';
import '../widgets/palette_provider.dart';
import '../widgets/home_header.dart';
import '../widgets/vault_carousel.dart';
import '../widgets/bottom_bar.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onToggleTheme;

  const HomeScreen({super.key, required this.onToggleTheme});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentCardIndex = 0;
  int _selectedCategory = 0;
  int _selectedDockIndex = 0;
  bool _showExpansion = false;
  bool _showAddPanel = false;
  Rect _cardRect = Rect.zero;
  final GlobalKey _cardKey = GlobalKey();
  late PageController _pageController;

  double get _safePage {
    try {
      return _pageController.page ?? _currentCardIndex.toDouble();
    } catch (_) {
      return _currentCardIndex.toDouble();
    }
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.78);
    _pageController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onCardTap() {
    final box = _cardKey.currentContext?.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final offset = box.localToGlobal(Offset.zero);
    setState(() {
      _cardRect = offset & box.size;
      _showExpansion = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.bgDark : AppColors.bgLight,
      body: PaletteProvider(
        accent: PaletteProvider.computeAccent(_safePage),
        child: Stack(
          children: [
            DynamicBackground(page: _safePage, isDark: isDark),
            const SecurityTapesBackground(),
            SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeHeader(
                    isDark: isDark,
                    selectedCategory: _selectedCategory,
                    onCategorySelected: (i) => setState(() => _selectedCategory = i),
                    safePage: _safePage,
                    onSearchTap: () {},
                  ),
                  Expanded(
                    child: VaultCarousel(
                      controller: _pageController,
                      isDark: isDark,
                      currentCardIndex: _currentCardIndex,
                      safePage: _safePage,
                      cardKey: _cardKey,
                      onCardTap: _onCardTap,
                      onPageChanged: (i) => setState(() => _currentCardIndex = i),
                    ),
                  ),
                ],
              ),
            ),
            BottomBar(
              isDark: isDark,
              selectedDockIndex: _selectedDockIndex,
              onDockSelected: (i) => setState(() => _selectedDockIndex = i),
              onThemeToggle: widget.onToggleTheme ?? () {},
              onAddTap: () => setState(() => _showAddPanel = true),
            ),
            if (_showExpansion)
              CardExpansion(
                item: vaultItems[_currentCardIndex],
                cardRect: _cardRect,
                onDismiss: () => setState(() => _showExpansion = false),
                isDark: isDark,
              ),
            if (_showAddPanel)
              AddPasswordPanel(
                onDismiss: () => setState(() => _showAddPanel = false),
                isDark: isDark,
              ),
          ],
        ),
      ),
    );
  }
}
