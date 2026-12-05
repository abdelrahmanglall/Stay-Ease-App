import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'preview/preview_shell.dart';
import 'routes/app_routes.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const StayEaseApp());
}

/// Root widget for the StayEase application.
class StayEaseApp extends StatelessWidget {
  const StayEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final useWebPreview = kIsWeb && Uri.base.queryParameters['mode'] != 'app';

    return ChangeNotifierProvider<AppState>(
      create: (_) => AppState(),
      child: Consumer<AppState>(
        builder: (context, appState, _) {
          return MaterialApp(
            title: 'StayEase',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme(),
            darkTheme: AppTheme.darkTheme(),
            themeMode: appState.themeMode,
            home: useWebPreview ? const PreviewShell() : null,
            initialRoute: useWebPreview ? null : AppRoutes.splash,
            onGenerateRoute: AppRoutes.onGenerateRoute,
          );
        },
      ),
    );
  }
}
