import '../core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/providers/theme_provider.dart';
import 'package:cleanarchitecturetemplate/core/router/app_router.dart';
import 'package:cleanarchitecturetemplate/app/injection_container.dart';

class AppName extends StatelessWidget {
  const AppName({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di<ThemeProvider>()),
      ], // contain only global providers.
      child: Consumer<ThemeProvider>(
        builder: (_, themeProvider, _) {
          return MaterialApp.router(
            title: 'App Name',
            debugShowCheckedModeBanner: false,

            // Themes
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeProvider.themeMode,

            // Router
            routerConfig: AppRouter.appRouter,
          );
        },
      ),
    );
  }
}
