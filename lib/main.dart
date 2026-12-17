import 'package:flutter/material.dart';

import 'screens/onboarding_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() => runApp(const MorkotBridalApp());

class MorkotBridalApp extends StatefulWidget {
  const MorkotBridalApp({super.key});
  @override
  State<MorkotBridalApp> createState() => _MorkotBridalAppState();
}

class _MorkotBridalAppState extends State<MorkotBridalApp> {
  final _state = AppState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      state: _state,
      child: ListenableBuilder(
        listenable: _state,
        builder: (_, _) => MaterialApp(
          title: 'Morkot Bridal',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: _state.themeMode,
          home: const OnboardingScreen(),
        ),
      ),
    );
  }
}
