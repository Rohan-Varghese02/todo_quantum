import 'package:flutter/material.dart';
import 'package:mt_todo/core/theme/app_pallete.dart';

class AppTheme {
  final darkTheme = ThemeData(
    scaffoldBackgroundColor: AppPallete.primaryColor,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.amber.shade300,
    ),
    appBarTheme: AppBarTheme(backgroundColor: Colors.amber.shade300),
  );
}
