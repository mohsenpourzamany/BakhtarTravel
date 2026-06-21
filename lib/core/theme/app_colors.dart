import 'package:flutter/material.dart';

/// رنگ‌های اصلی برند Bakhtar Travel
/// استخراج شده از لوگوی رسمی
class AppColors {
  AppColors._();

  // ─── Brand Colors ──────────────────────────────────────
  static const Color navy      = Color(0xFF0D2B6B); // آبی تیره — رنگ اصلی
  static const Color blue      = Color(0xFF1565C0); // آبی — header، دکمه
  static const Color sky       = Color(0xFF2196F3); // آبی روشن — accent
  static const Color lightBlue = Color(0xFF64B5F6); // آبی خیلی روشن
  static const Color gold      = Color(0xFFF9A825); // طلایی — CTA، highlight
  static const Color goldDark  = Color(0xFFE65100); // طلایی تیره

  // ─── Light Theme ───────────────────────────────────────
  static const Color lightBackground   = Color(0xFFF4F7FC); // پس‌زمینه اصلی
  static const Color lightSurface      = Color(0xFFFFFFFF); // کارت، bottom sheet
  static const Color lightBorder       = Color(0xFFE3EDF8); // خط جداکننده
  static const Color lightInputFill    = Color(0xFFF4F7FC); // پس‌زمینه input
  static const Color lightTextPrimary  = Color(0xFF0D2B6B); // متن اصلی
  static const Color lightTextSecond   = Color(0xFF546E7A); // متن ثانویه
  static const Color lightTextHint     = Color(0xFFADB5BD); // placeholder

  // ─── Dark Theme ────────────────────────────────────────
  static const Color darkBackground   = Color(0xFF0B1A33); // پس‌زمینه اصلی تیره
  static const Color darkSurface      = Color(0xFF142040); // کارت تیره
  static const Color darkSurface2     = Color(0xFF0D1F3C); // لایه دوم
  static const Color darkBorder       = Color(0xFF1E3A5F); // خط جداکننده تیره
  static const Color darkInputFill    = Color(0xFF0B1A33); // پس‌زمینه input تیره
  static const Color darkTextPrimary  = Color(0xFFFFFFFF); // متن اصلی
  static const Color darkTextSecond   = Color(0xFF90A4AE); // متن ثانویه
  static const Color darkTextHint     = Color(0xFF546E7A); // placeholder

  // ─── Semantic Colors ───────────────────────────────────
  static const Color success     = Color(0xFF4CAF50);
  static const Color successBg   = Color(0xFFE8F5E9);
  static const Color warning     = Color(0xFFFF9800);
  static const Color warningBg   = Color(0xFFFFF3E0);
  static const Color error       = Color(0xFFE53935);
  static const Color errorBg     = Color(0xFFFFEBEE);
  static const Color info        = Color(0xFF2196F3);
  static const Color infoBg      = Color(0xFFE3F2FD);

  // ─── Gradients ─────────────────────────────────────────
  static const LinearGradient navyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [navy, blue],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gold, Color(0xFFF5D76E)],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [navy, Color(0xFF1A3A7A)],
  );
}
