// lib/src/config/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'app_colors.dart';

final ThemeData appTheme = ThemeData(
  // تعيين اللون الأساسي
  primaryColor: AppColors.primaryColor,

  // تعيين لون خلفية الشاشة
  scaffoldBackgroundColor: AppColors.backgroundColor,

  // إعداد ثيم شريط التطبيق العلوي
  appBarTheme: const AppBarTheme(
    color: AppColors.primaryColor,
    elevation: 0, // إزالة الظل من الشريط العلوي
    titleTextStyle: TextStyle(color: AppColors.white, fontSize: 20),
    iconTheme: IconThemeData(color: AppColors.white),
  ),

  // إعداد ثيم الأزرار المرتفعة (مثل زر "تسجيل الدخول")
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primaryColor, // لون خلفية الزر
      foregroundColor: AppColors.white, // لون نص الزر
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0), // زوايا الزر
      ),
      minimumSize: const Size(double.infinity, 50), // حجم الزر كاملاً
    ),
  ),

  // إعداد ثيم حقول الإدخال (Input Fields)
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.white, // لون الخلفية داخل حقل الإدخال
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.0),
      borderSide: BorderSide.none, // لجعل الحدود غير مرئية كما في الصورة
    ),
    focusedBorder: OutlineInputBorder( // عند التركيز على الحقل
      borderRadius: BorderRadius.circular(8.0),
      borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
  ),

  // إعداد ثيم النصوص الافتراضي
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: AppColors.black),
    bodyMedium: TextStyle(color: AppColors.darkGrey),
  ),

  useMaterial3: false, // إذا كنت تستهدف Material 2 للحصول على الشكل الأقرب
);
