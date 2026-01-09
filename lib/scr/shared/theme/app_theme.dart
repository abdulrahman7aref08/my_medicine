// lib/src/config/theme/app_theme.dart

// مسار افتراضي: lib/src/core/config/app_theme.dart

/*
import 'package:flutter/material.dart';

// ----------------------------------------------------
// 1. تعريف الألوان
// ----------------------------------------------------
const Color primaryColor = Color(0xFFD9D9D9); // لون الأزرار والخلفيات الرمادية
const Color screenBackgroundColor = Color(0xFFF3F3F3); // لون الخلفية الرئيسية (Scaffold)
const Color deleteErrorColor = Colors.red;
const Color cardColor = Colors.white;
const Color buttonTextColor = Colors.black;

final BorderRadius buttonBorderRadius = BorderRadius.circular(8.0);

// ----------------------------------------------------
// 2. تجميع الـ ThemeData
// ----------------------------------------------------
final ThemeData lightTheme = ThemeData(
  // 1. الألوان العامة والخطوط
  scaffoldBackgroundColor: screenBackgroundColor,
  primaryColor: primaryColor,
  colorScheme: ColorScheme.light(
    primary: primaryColor,
    secondary: primaryColor,
    background: screenBackgroundColor,
    error: deleteErrorColor,
    onPrimary: buttonTextColor,
  ),
  fontFamily: 'Roboto',

  // 2. Theme الـ AppBar
  appBarTheme: const AppBarTheme(
    backgroundColor: primaryColor,
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.black, size: 24),
    actionsIconTheme: IconThemeData(color: Colors.black, size: 24),
    titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
  ),

  // 3. Theme الـ Buttons
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: primaryColor,
      foregroundColor: buttonTextColor,
      shape: RoundedRectangleBorder(borderRadius: buttonBorderRadius),
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 16),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    ),
  ),

  // 4. Theme الـ Cards
  cardTheme: CardThemeData(
    color: cardColor,
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12.0),
    ),
    margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
  ),

  // 5. Theme شريط التنقل السفلي
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: primaryColor,
    selectedItemColor: Colors.black,
    unselectedItemColor: Colors.black,
    elevation: 0,
  ),
);

 */


import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: const Color(0xFFE31E24),
      scaffoldBackgroundColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFE31E24),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        selectedItemColor: Color(0xFFE31E24),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}

