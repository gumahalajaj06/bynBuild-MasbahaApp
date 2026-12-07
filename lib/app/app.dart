import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/platform/platform_utils.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../presentation/controllers/providers.dart';
import '../presentation/screens/app_shell.dart';

class MasbahatiApp extends ConsumerWidget {
  const MasbahatiApp({super.key});

  static const _delegates = [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
  static const _locales = [Locale('ar'), Locale('en')];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final locale = Locale(s.locale);

    if (PlatformUtils.isIOS) {
      final b = s.themeMode == 'light'
          ? Brightness.light
          : s.themeMode == 'dark'
              ? Brightness.dark
              : null; // null = follow system
      return CupertinoApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        supportedLocales: _locales,
        localizationsDelegates: _delegates,
        theme: CupertinoThemeData(
          brightness: b,
          primaryColor: AppColors.emerald,
        ),
        home: const AppShell(),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      supportedLocales: _locales,
      localizationsDelegates: _delegates,
      theme: AppTheme.material(Brightness.light),
      darkTheme: AppTheme.material(Brightness.dark),
      themeMode: s.themeMode == 'light'
          ? ThemeMode.light
          : s.themeMode == 'dark'
              ? ThemeMode.dark
              : ThemeMode.system,
      home: const AppShell(),
    );
  }
}
