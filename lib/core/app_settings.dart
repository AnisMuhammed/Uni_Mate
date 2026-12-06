import 'package:flutter/material.dart';

/// Global app settings.
///
/// Kept in its own file so screens do not have to import `main.dart`
/// (which used to create a circular dependency).
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier<ThemeMode>(
  ThemeMode.light,
);
final ValueNotifier<Locale> localeNotifier = ValueNotifier<Locale>(
  const Locale('ar'),
);
