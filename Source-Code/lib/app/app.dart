import 'package:material_ui/material_ui.dart';
import 'package:morning_momentum/app/navigation/app_shell.dart';
import 'package:morning_momentum/app/state/app_state_scope.dart';
import 'package:morning_momentum/core/services/storage_service.dart';
import 'package:morning_momentum/core/theme/app_theme.dart';

/// Root widget for Morning Momentum.
class MorningMomentumApp extends StatefulWidget {
  const MorningMomentumApp({
    super.key,
    this.storage,
  });

  final StorageService? storage;

  @override
  State<MorningMomentumApp> createState() => _MorningMomentumAppState();
}

class _MorningMomentumAppState extends State<MorningMomentumApp> {
  late final AppController _controller;
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _controller = AppController(
      storage: widget.storage ?? InMemoryStorageService(),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppStateScope(
      controller: _controller,
      child: MaterialApp(
        title: 'Morning Momentum',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: _themeMode,
        home: AppShell(
          themeMode: _themeMode,
          onToggleTheme: _toggleTheme,
        ),
      ),
    );
  }
}
