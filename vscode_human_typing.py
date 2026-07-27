#!/usr/bin/env python3
"""
Slow human typing - writes character by character to file.
Run run_flutter.sh separately for hot reload.
"""
import sys
import time
import random

TARGET = '/Users/youssef/Downloads/untitled folder 2/lib/screens/home_screen.dart'

ADJACENT = {
    'a': 'sqwz', 'b': 'vghn', 'c': 'xdfv', 'd': 'sfcxer', 'e': 'wsdr',
    'f': 'dgcvrt', 'g': 'fhbvty', 'h': 'gjbnyu', 'i': 'ujko', 'j': 'hknmui',
    'k': 'jlmio', 'l': 'kop', 'm': 'njk', 'n': 'bhjm', 'o': 'iklp',
    'p': 'ol', 'q': 'wa', 'r': 'edft', 's': 'awedxz', 't': 'rfgy',
    'u': 'yhji', 'v': 'cfgb', 'w': 'qase', 'x': 'zsdc', 'y': 'tghu',
    'z': 'asx',
}

def typo_key(char):
    low = char.lower()
    if low in ADJACENT:
        t = random.choice(ADJACENT[low])
        return t.upper() if char.isupper() else t
    return char

def write_file(content):
    with open(TARGET, 'w') as f:
        f.write(content)

HEADER = """import 'package:flutter/material.dart';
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
"""

FOOTER = """        ),
      ),
    );
  }
}
"""

STAGES = [
    ("DynamicBackground",
     "            DynamicBackground(page: _safePage, isDark: isDark),\n"),
    ("SecurityTapesBackground",
     "            const SecurityTapesBackground(),\n"),
    ("SafeArea + HomeHeader + VaultCarousel",
     "            SafeArea(\n"
     "              bottom: false,\n"
     "              child: Column(\n"
     "                crossAxisAlignment: CrossAxisAlignment.start,\n"
     "                children: [\n"
     "                  HomeHeader(\n"
     "                    isDark: isDark,\n"
     "                    selectedCategory: _selectedCategory,\n"
     "                    onCategorySelected: (i) => setState(() => _selectedCategory = i),\n"
     "                    safePage: _safePage,\n"
     "                    onSearchTap: () {},\n"
     "                  ),\n"
     "                  Expanded(\n"
     "                    child: VaultCarousel(\n"
     "                      controller: _pageController,\n"
     "                      isDark: isDark,\n"
     "                      currentCardIndex: _currentCardIndex,\n"
     "                      safePage: _safePage,\n"
     "                      cardKey: _cardKey,\n"
     "                      onCardTap: _onCardTap,\n"
     "                      onPageChanged: (i) => setState(() => _currentCardIndex = i),\n"
     "                    ),\n"
     "                  ),\n"
     "                ],\n"
     "              ),\n"
     "            ),\n"),
    ("BottomBar",
     "            BottomBar(\n"
     "              isDark: isDark,\n"
     "              selectedDockIndex: _selectedDockIndex,\n"
     "              onDockSelected: (i) => setState(() => _selectedDockIndex = i),\n"
     "              onThemeToggle: widget.onToggleTheme ?? () {},\n"
     "              onAddTap: () => setState(() => _showAddPanel = true),\n"
     "            ),\n"),
    ("CardExpansion",
     "            if (_showExpansion)\n"
     "              CardExpansion(\n"
     "                item: vaultItems[_currentCardIndex],\n"
     "                cardRect: _cardRect,\n"
     "                onDismiss: () => setState(() => _showExpansion = false),\n"
     "                isDark: isDark,\n"
     "              ),\n"),
    ("AddPasswordPanel",
     "            if (_showAddPanel)\n"
     "              AddPasswordPanel(\n"
     "                onDismiss: () => setState(() => _showAddPanel = false),\n"
     "                isDark: isDark,\n"
     "              ),\n"),
]


def main():
    print("\033[36m")
    print("=" * 50)
    print("  Slow Human Typing")
    print("=" * 50)
    print("\033[0m\n")

    write_file(HEADER + "          children: [\n" + "          ],\n" + FOOTER)

    accumulated = ""
    errors = 0

    for stage_idx, (name, new_lines) in enumerate(STAGES):
        print(f"\033[33m--- {name} ---\033[0m\n")

        for char in new_lines:
            if char == '\n':
                delay = random.uniform(0.2, 0.5)
            elif char in '({[':
                delay = random.uniform(0.08, 0.2)
            elif char in ')}]':
                delay = random.uniform(0.07, 0.18)
            elif char == ',':
                delay = random.uniform(0.06, 0.15)
            elif char == ':':
                delay = random.uniform(0.05, 0.12)
            elif char == ' ':
                delay = random.uniform(0.04, 0.1)
            else:
                delay = random.uniform(0.04, 0.12)

            if random.random() < 0.04:
                delay += random.uniform(0.3, 1.0)

            time.sleep(delay)

            if random.random() < 0.08 and char not in '\n ':
                wrong = typo_key(char)
                test_content = HEADER + "          children: [\n" + accumulated + wrong + "\n" + "          ],\n" + FOOTER
                write_file(test_content)
                sys.stdout.write(f"\033[31m{wrong}\033[0m")
                sys.stdout.flush()
                time.sleep(random.uniform(0.3, 0.7))
                sys.stdout.write("\b \b")
                sys.stdout.flush()
                time.sleep(random.uniform(0.15, 0.35))
                errors += 1

            accumulated += char
            full_content = HEADER + "          children: [\n" + accumulated + "          ],\n" + FOOTER
            write_file(full_content)

            if char == '\n':
                sys.stdout.write("\n")
            else:
                sys.stdout.write(f"\033[32m{char}\033[0m")
            sys.stdout.flush()

        print(f"\n\033[36m  >> {name} done!\033[0m")
        time.sleep(1)

    print(f"\n\033[32mDone! {errors} typos fixed.\033[0m\n")


if __name__ == "__main__":
    main()
