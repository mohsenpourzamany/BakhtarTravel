import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  // ─── فونت اصلی ─────────────────────────────────────────
  // Vazirmatn برای فارسی/عربی + fallback برای لاتین
  static const String _fontFamily = 'Vazirmatn';

  // ─── Light Theme ───────────────────────────────────────
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        fontFamily: _fontFamily,
        colorScheme: const ColorScheme.light(
          primary: AppColors.navy,
          secondary: AppColors.gold,
          surface: AppColors.lightSurface,
          error: AppColors.error,
          onPrimary: Colors.white,
          onSecondary: AppColors.navy,
          onSurface: AppColors.lightTextPrimary,
        ),

        scaffoldBackgroundColor: AppColors.lightBackground,

        // ── AppBar ──
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.blue,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          titleTextStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),

        // ── Bottom Navigation ──
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.lightSurface,
          selectedItemColor: AppColors.navy,
          unselectedItemColor: Color(0xFFC5D5E8),
          type: BottomNavigationBarType.fixed,
          elevation: 8,
          selectedLabelStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 10,
          ),
        ),

        // ── Card ──
        cardTheme: CardTheme(
          color: AppColors.lightSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.lightBorder),
          ),
        ),

        // ── ElevatedButton — دکمه اصلی navy ──
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.navy,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
            elevation: 0,
          ),
        ),

        // ── OutlinedButton — دکمه ghost ──
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.blue,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            side: const BorderSide(color: AppColors.lightBorder),
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // ── TextButton ──
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.blue,
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // ── InputDecoration — فیلدهای ورودی ──
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.lightInputFill,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error),
          ),
          hintStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 13,
            color: AppColors.lightTextHint,
          ),
          labelStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 13,
            color: AppColors.lightTextSecond,
          ),
        ),

        // ── Divider ──
        dividerTheme: const DividerThemeData(
          color: AppColors.lightBorder,
          thickness: 1,
          space: 1,
        ),

        // ── Chip ──
        chipTheme: ChipThemeData(
          backgroundColor: AppColors.lightInputFill,
          labelStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 11,
            color: AppColors.lightTextPrimary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.lightBorder),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        ),

        // ── Text ──
        textTheme: _buildTextTheme(AppColors.lightTextPrimary),
      );

  // ─── Dark Theme ────────────────────────────────────────
  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        fontFamily: _fontFamily,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.sky,
          secondary: AppColors.gold,
          surface: AppColors.darkSurface,
          error: AppColors.error,
          onPrimary: Colors.white,
          onSecondary: AppColors.navy,
          onSurface: AppColors.darkTextPrimary,
        ),

        scaffoldBackgroundColor: AppColors.darkBackground,

        // ── AppBar ──
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBackground,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
          ),
          titleTextStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),

        // ── Bottom Navigation ──
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.darkBackground,
          selectedItemColor: AppColors.gold,
          unselectedItemColor: Color(0xFF2E4A6A),
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedLabelStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontFamily: _fontFamily,
            fontSize: 10,
          ),
        ),

        // ── Card ──
        cardTheme: CardTheme(
          color: AppColors.darkSurface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: AppColors.darkBorder),
          ),
        ),

        // ── ElevatedButton ──
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
            elevation: 0,
          ),
        ),

        // ── OutlinedButton ──
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            side: const BorderSide(color: AppColors.darkBorder),
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // ── TextButton ──
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.sky,
            textStyle: const TextStyle(
              fontFamily: _fontFamily,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        // ── InputDecoration ──
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.darkInputFill,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.darkBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.sky, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error),
          ),
          hintStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 13,
            color: AppColors.darkTextHint,
          ),
          labelStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 13,
            color: AppColors.darkTextSecond,
          ),
        ),

        // ── Divider ──
        dividerTheme: const DividerThemeData(
          color: AppColors.darkBorder,
          thickness: 1,
          space: 1,
        ),

        // ── Chip ──
        chipTheme: ChipThemeData(
          backgroundColor: AppColors.darkSurface2,
          labelStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 11,
            color: AppColors.darkTextPrimary,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.darkBorder),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        ),

        // ── Text ──
        textTheme: _buildTextTheme(AppColors.darkTextPrimary),
      );

  // ─── Text Theme مشترک ──────────────────────────────────
  static TextTheme _buildTextTheme(Color primary) => TextTheme(
        // عنوان‌های بزرگ
        displayLarge: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        displayMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),

        // عنوان صفحه
        headlineLarge: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        headlineMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        headlineSmall: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),

        // عنوان کارت
        titleLarge: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        titleMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        titleSmall: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),

        // متن اصلی
        bodyLarge: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: primary,
            fontFamily: _fontFamily),
        bodyMedium: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: primary,
            fontFamily: _fontFamily),
        bodySmall: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: primary,
            fontFamily: _fontFamily),

        // label و caption
        labelLarge: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        labelMedium: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: primary,
            fontFamily: _fontFamily),
        labelSmall: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w400,
            color: primary,
            fontFamily: _fontFamily,
            letterSpacing: 0.5),
      );
}
