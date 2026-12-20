import 'package:flutter/material.dart';
import 'package:lucide_flutter/lucide_flutter.dart';

ThemeData lightMode = ThemeData(
  actionIconTheme: ActionIconThemeData(
    drawerButtonIconBuilder: (_) => const Icon(LucideIcons.menu),
    backButtonIconBuilder: (context) => Icon(
      Directionality.of(context) == TextDirection.rtl
          ? LucideIcons.arrowRight
          : LucideIcons.arrowLeft,
    ),
  ),
  colorScheme: ColorScheme.light(
    surface: Colors.grey.shade300,
    primary: Colors.grey.shade500,
    secondary: Colors.grey.shade200,
    tertiary: Colors.white,
    inversePrimary: Colors.grey.shade900,
  ),
);
