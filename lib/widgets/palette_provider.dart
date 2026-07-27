import 'package:flutter/material.dart';
import '../models/vault_item.dart';

class PaletteProvider extends InheritedWidget {
  final Color accent;

  const PaletteProvider({
    super.key,
    required this.accent,
    required super.child,
  });

  static Color of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<PaletteProvider>()!.accent;
  }

  static Color computeAccent(double page) {
    final max = (vaultItems.length - 1).toDouble();
    final p = page.clamp(0.0, max);
    final left = p.toInt();
    final right = (left + 1).clamp(0, vaultItems.length - 1);
    final t = p - left;
    return Color.lerp(
      vaultItems[left].accentColor,
      vaultItems[right].accentColor,
      t,
    )!;
  }

  @override
  bool updateShouldNotify(PaletteProvider oldWidget) => accent != oldWidget.accent;
}
