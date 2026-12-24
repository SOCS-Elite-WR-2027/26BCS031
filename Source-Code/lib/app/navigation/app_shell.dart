import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/core/theme/app_tokens.dart';
import 'package:morning_momentum/features/create/create_screen.dart';
import 'package:morning_momentum/features/home/home_screen.dart';
import 'package:morning_momentum/features/plans/plans_screen.dart';
import 'package:morning_momentum/features/profile/profile_screen.dart';
import 'package:morning_momentum/features/reports/reports_screen.dart';

/// Mobile-first 5-tab navigation shell: Home, Plans, Create, Reports, Profile.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Morning Momentum',
    'Plans',
    'Create',
    'Reports',
    'Profile',
  ];

  Widget _buildScreen(int index) {
    return switch (index) {
      0 => const HomeScreen(key: ValueKey('home')),
      1 => const PlansScreen(key: ValueKey('plans')),
      2 => const CreateScreen(key: ValueKey('create')),
      3 => const ReportsScreen(key: ValueKey('reports')),
      4 => ProfileScreen(
          key: const ValueKey('profile'),
          themeMode: widget.themeMode,
          onToggleTheme: widget.onToggleTheme,
        ),
      _ => const HomeScreen(key: ValueKey('home')),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.themeMode == ThemeMode.dark;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: AppTokens.animFast,
          switchInCurve: AppTokens.animCurve,
          child: Text(
            _titles[_selectedIndex],
            key: ValueKey(_titles[_selectedIndex]),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppTokens.spaceSm),
            child: IconButton.filledTonal(
              tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
              style: IconButton.styleFrom(
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
              ),
              icon: AnimatedSwitcher(
                duration: AppTokens.animFast,
                child: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  key: ValueKey(isDark),
                  size: 20,
                ),
              ),
              onPressed: widget.onToggleTheme,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: AppTokens.animMedium,
          switchInCurve: AppTokens.animCurve,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.02),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            );
          },
          child: _buildScreen(_selectedIndex),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: colorScheme.outlineVariant, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.event_note_outlined),
              selectedIcon: Icon(Icons.event_note_rounded),
              label: 'Plans',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_circle_outline_rounded),
              selectedIcon: Icon(Icons.add_circle_rounded),
              label: 'Create',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart_rounded),
              label: 'Reports',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
