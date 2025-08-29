import 'package:flutter/material.dart';

abstract class ModeColor {
  Color get backgroundColor;
  Color get iconColor;
  Color get containerTextField;
  Color get containerTextFieldSearch;
  Color get containerBorderColor;
  Color get containerBorderColorMain;
  Color get containerCreateColor;
  Color get containerMainColor;
  Color get containerNewInformationColor;
  Color get textNewInformationColor;
  Color get textFieldColor;
  Color get textFieldTitleColor;
  Color get textFieldCursorColor;
  Color get hintColor;
  Color get textInformationColor;
  Color get textAppBarColor;
  Color get textCreateBtnColor;
  Color get textMainCardColor;
  Color get labelColor;
}

class LightColor implements ModeColor {
  @override
  Color get backgroundColor => const Color(0xFFFAE3E9);
  @override
  Color get iconColor => Colors.white;
  @override
  Color get containerTextField => Colors.white;
  @override
  Color get containerTextFieldSearch => Colors.transparent;
  @override
  Color get containerBorderColor => Color(0xFFD8D8D8);
  @override
  Color get containerBorderColorMain => const Color(0xFF7DE9E9);
  @override
  Color get containerCreateColor => const Color(0xFF2181AB);
  @override
  Color get containerMainColor => Colors.white;
  @override
  Color get containerNewInformationColor => Colors.white;
  @override
  Color get textNewInformationColor => Colors.white;
  @override
  Color get textFieldColor => Colors.black;
  @override
  Color get textFieldTitleColor => Colors.black;
  @override
  Color get textFieldCursorColor => Colors.black;
  @override
  Color get hintColor => Colors.black;
  @override
  Color get labelColor => Colors.white;
  @override
  Color get textInformationColor => Colors.white;
  @override
  Color get textAppBarColor => Colors.white;
  @override
  Color get textCreateBtnColor => Colors.white;
  @override
  Color get textMainCardColor => Color(0xFF4430A1);
}

class DarkColor implements ModeColor {
  @override
  Color get backgroundColor => const Color(0xFF121212);
  @override
  Color get iconColor => const Color(0xFFF5CBB5);
  @override
  Color get containerTextField => const Color(0xFF1E1E1E);
  @override
  Color get containerTextFieldSearch => Colors.transparent;
  @override
  Color get containerBorderColor => const Color(0xFFF5CBB5);
  @override
  Color get containerBorderColorMain => const Color(0xFF7DE9E9);
  @override
  Color get containerCreateColor => const Color(0xFF4CAF50);
  @override
  Color get containerMainColor => const Color(0xFFF5CBB5);
  @override
  Color get containerNewInformationColor => const Color(0xFF2196F3);
  @override
  Color get textFieldCursorColor => Colors.white;
  @override
  Color get textNewInformationColor => Colors.white;
  @override
  Color get textFieldColor => const Color(0xFFF5CBB5);
  @override
  Color get textFieldTitleColor => Colors.white;
  @override
  Color get hintColor => const Color(0xFFF5CBB5).withOpacity(0.7);
  @override
  Color get labelColor => Color(0xFF2E5AAC);
  @override
  Color get textInformationColor => Colors.white;
  @override
  Color get textAppBarColor => const Color(0xFFF5CBB5);
  @override
  Color get textCreateBtnColor => Colors.white;
  @override
  Color get textMainCardColor => const Color(0xFFF5CBB5);
}

// Example usage:
// ModeColor colors = isDarkMode ? DarkColor() : LightColor();
// Then use colors.backgroundColor, etc.
