export 'package:flutter/material.dart';
export 'package:flutter_screenutil/flutter_screenutil.dart';
export 'package:google_fonts/google_fonts.dart';
export 'my_color.dart'; // Экспорт цветов
export 'text_style.dart'; // Экспорт стилей текста
export 'decoration.dart'; // Экспорт стилей текста

import 'package:cycle_works_planner/them/them.dart';

enum AppThemeType { light, dark }

extension AppThemeTypeExtension on AppThemeType {
  String get name {
    switch (this) {
      case AppThemeType.light:
        return 'light';
      case AppThemeType.dark:
        return 'dark';
    }
  }

  ModeColor get colors {
    switch (this) {
      case AppThemeType.light:
        return LightColor();
      case AppThemeType.dark:
        return DarkColor();
    }
  }
}

// 5. Главный класс темы
class AppTheme {
  final ModeColor colors;
  final AppTextStyles textStyles;
  final AppDecorations decorations;
  final ThemeData materialTheme;

  AppTheme._({
    required this.colors,
    required this.textStyles,
    required this.decorations,
    required this.materialTheme,
  });

  factory AppTheme.light() {
    final colors = LightColor();
    return AppTheme._(
      colors: colors,
      textStyles: AppTextStyles(colors),
      decorations: AppDecorations(colors),
      materialTheme: ThemeData.light().copyWith(
        scaffoldBackgroundColor: colors.backgroundColor,
        colorScheme: ColorScheme.light(
          primary: colors.containerMainColor,
          secondary: colors.containerCreateColor,
        ),
      ),
    );
  }

  factory AppTheme.dark() {
    final colors = DarkColor();
    return AppTheme._(
      colors: colors,
      textStyles: AppTextStyles(colors),
      decorations: AppDecorations(colors),
      materialTheme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.dark(
          primary: colors.containerMainColor,
          secondary: colors.containerCreateColor,
        ),
      ),
    );
  }

  factory AppTheme.fromType(AppThemeType type) {
    switch (type) {
      case AppThemeType.light:
        return AppTheme.light();
      case AppThemeType.dark:
        return AppTheme.dark();
    }
  }

  AppThemeType get type =>
      colors is LightColor ? AppThemeType.light : AppThemeType.dark;

  AppTheme get inverted =>
      colors is LightColor ? AppTheme.dark() : AppTheme.light();
}
