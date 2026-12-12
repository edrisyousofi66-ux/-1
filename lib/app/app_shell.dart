import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rate_now/l10n/app_strings.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: navigationShell,
    bottomNavigationBar: NavigationBar(
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: (i) => navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
        NavigationDestination(icon: Icon(Icons.currency_exchange), label: 'تبدیل'),
        NavigationDestination(icon: Icon(Icons.workspace_premium_outlined), label: 'طلا'),
        NavigationDestination(icon: Icon(Icons.calculate_outlined), label: 'محاسبه'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'تنظیمات'),
      ],
    ),
  );
}
