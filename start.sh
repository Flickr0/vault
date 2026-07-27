#!/bin/bash
cd "/Users/youssef/Downloads/untitled folder 2"

echo "========================================="
echo "  Opening Flutter + Typing terminals"
echo "========================================="

# Write valid code first
cat > lib/screens/home_screen.dart << 'DARTEOF'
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
          ],
        ),
      ),
    );
  }
}
DARTEOF

# Open Terminal 1: flutter run
osascript -e "
tell application \"Terminal\"
    activate
    do script \"cd \\\"/Users/youssef/Downloads/untitled folder 2\\\" && flutter run\"
end tell
"

echo ""
echo "Terminal 1 opened: flutter run"
echo ""
echo "============================================"
echo "  WAIT for app to open on simulator"
echo "  THEN run in Terminal 2:"
echo ""
echo "  cd \\\"/Users/youssef/Downloads/untitled folder 2\\\""
echo "  python3 vscode_human_typing.py"
echo "============================================"
