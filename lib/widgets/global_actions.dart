import 'package:flutter/material.dart';

import '../state/app_state.dart';

/// KM/EN switch, light/dark toggle (+ optional notification bell) for AppBars.
class GlobalActions extends StatelessWidget {
  final bool showBell;
  const GlobalActions({super.key, this.showBell = false});

  @override
  Widget build(BuildContext context) {
    final app = context.app;
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ActionChip(
          visualDensity: VisualDensity.compact,
          avatar: Icon(Icons.translate, size: 16, color: cs.secondary),
          label: Text(
            app.isKm ? 'KM' : 'EN',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          onPressed: app.toggleLanguage,
        ),
        IconButton(
          tooltip: context.tr('Toggle theme', 'ប្តូរបែបផែន'),
          visualDensity: VisualDensity.compact,
          onPressed: app.toggleTheme,
          icon: Icon(
            app.isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
        ),
        if (showBell)
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  context.tr('No new notifications', 'គ្មានការជូនដំណឹងថ្មី'),
                ),
              ),
            ),
            icon: const Icon(Icons.notifications_none),
          ),
        const SizedBox(width: 8),
      ],
    );
  }
}
