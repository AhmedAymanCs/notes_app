import 'package:flutter/material.dart';
import 'package:notes/core/utils/color_manager.dart';

class ThemeManager {
  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: ColorManager.primaryColor,
    appBarTheme: AppBarTheme(backgroundColor: ColorManager.primaryColor),
  );
}
