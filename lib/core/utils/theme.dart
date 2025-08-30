import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/extension.dart';

class Themes {
  static final lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: "Josefin Sans",
    // scaffoldBackgroundColor: Color(0xFFD7ED5D),
    colorScheme: ColorScheme.light(primary: Colors.white),
    textTheme: _textTheme.apply(
      bodyColor: Colors.black,
      displayColor: Colors.black,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MalakColors.textSecondary),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: MalakColors.textSecondary),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      filled: true,
      
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size.fromHeight(64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        backgroundColor: MalakColors.primary,
        foregroundColor: Colors.white,
        textStyle: TextStyle(
          color: Colors.white,
          fontSize: 20.sp,
          fontFamily: "Josefin Sans",
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );

  static TextTheme get _textTheme {
    return Typography.englishLike2021.copyWith(
      headlineLarge: TextStyle(
        fontSize: 40.sp,
        fontWeight: FontWeight.w400,
        color: Colors.white,
        fontFamily: "Josefin Sans",
        fontVariations: FontVariations.w800,
        height: 1.10,
      ),
      headlineMedium: TextStyle(
        fontSize: 24.sp,
        fontFamily: "Josefin Sans",
        fontWeight: FontWeight.w700,
        fontVariations: FontVariations.w700,
        height: 1.10,
        letterSpacing: -0.56,
      ),
      headlineSmall: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 16.sp,
        fontWeight: FontWeight.w400,
        fontVariations: FontVariations.w700,
      ),
      titleLarge: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 20.sp,
        fontVariations: FontVariations.w700,
      ),
      titleMedium: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 14.sp,
        fontVariations: FontVariations.w400,
      ),
      bodyLarge: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 12.sp,
        fontVariations: FontVariations.w700,
      ),
      bodyMedium: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 14.sp,
        fontVariations: FontVariations.w400,
        // color: Color(0xFF777777)
      ),
      bodySmall: TextStyle(
        fontFamily: "Josefin Sans",
        fontSize: 12.sp,
        fontVariations: FontVariations.w400,
        height: 1.30,
      ),
    );
  }
}
