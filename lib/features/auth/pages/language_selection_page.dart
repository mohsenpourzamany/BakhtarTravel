import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

// ── مدل هر زبان ───────────────────────────────────────────
class _Language {
  final String name;       // نام زبان به خودش
  final String subtitle;   // نام زبان به انگلیسی
  final String flagAsset;  // مسیر عکس پرچم
  final Locale locale;     // locale مربوطه
  final bool isRtl;        // آیا RTL است؟

  const _Language({
    required this.name,
    required this.subtitle,
    required this.flagAsset,
    required this.locale,
    this.isRtl = false,
  });
}

// ── لیست زبان‌های پشتیبانی شده ───────────────────────────
const List<_Language> _languages = [
  _Language(
    name: 'فارسی',
    subtitle: 'Persian',
    flagAsset: 'assets/icons/flag_ir.png',
    locale: Locale('fa', 'IR'),
    isRtl: true,
  ),
  _Language(
    name: 'العربية',
    subtitle: 'Arabic',
    flagAsset: 'assets/icons/flag_sa.png',
    locale: Locale('ar', 'AE'),
    isRtl: true,
  ),
  _Language(
    name: 'English',
    subtitle: 'English',
    flagAsset: 'assets/icons/flag_gb.png',
    locale: Locale('en', 'US'),
  ),
  _Language(
    name: 'اردو',
    subtitle: 'Urdu',
    flagAsset: 'assets/icons/flag_pk.png',
    locale: Locale('ur', 'PK'),
    isRtl: true,
  ),
  _Language(
    name: 'हिंदी',
    subtitle: 'Hindi',
    flagAsset: 'assets/icons/flag_in.png',
    locale: Locale('hi', 'IN'),
  ),
  _Language(
    name: 'Русский',
    subtitle: 'Russian',
    flagAsset: 'assets/icons/flag_ru.png',
    locale: Locale('ru', 'RU'),
  ),
];

// ── Provider برای زبان انتخاب شده ────────────────────────
final selectedLanguageProvider = StateProvider<int>((ref) => 0);

class LanguageSelectionPage extends ConsumerWidget {
  const LanguageSelectionPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedIndex = ref.watch(selectedLanguageProvider);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── بک‌گراند ──
          Image.asset(
            isDark
                ? 'assets/images/BackgroundDarkBakhtar.png'
                : 'assets/images/BackgroundLightBakhtar.png',
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Column(
              children: [
                // ── هدر: لوگو + بک‌گراند ──
                SizedBox(
                  height: 180,
                  child: Center(
                    child: Image.asset(
                      'assets/logos/BakhtarTravelLogo-.png',
                      width: 160,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // ── کارت اصلی (سفید/تیره) ──
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkSurface.withOpacity(0.97)
                          : Colors.white.withOpacity(0.97),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 28),

                        // ── عنوان ──
                        Text(
                          'Choose Your Language',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white
                                : AppColors.navy,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          'Please select your preferred language\nto continue',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            color: isDark
                                ? Colors.white.withOpacity(0.5)
                                : AppColors.lightTextSecond,
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── لیست زبان‌ها ──
                        Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: _languages.length,
                            separatorBuilder: (_, __) => Divider(
                              height: 1,
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder,
                            ),
                            itemBuilder: (context, index) {
                              final lang = _languages[index];
                              final isSelected = selectedIndex == index;

                              return _LanguageItem(
                                language: lang,
                                isSelected: isSelected,
                                isDark: isDark,
                                onTap: () => ref
                                    .read(selectedLanguageProvider.notifier)
                                    .state = index,
                              );
                            },
                          ),
                        ),

                        // ── دکمه Continue ──
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                          child: ElevatedButton(
                            onPressed: () => _onContinue(
                              context,
                              ref,
                              _languages[selectedIndex],
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: const Size(double.infinity, 52),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              textStyle: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            child: const Text('Continue'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onContinue(
    BuildContext context,
    WidgetRef ref,
    _Language lang,
  ) async {
    // ۱. زبان رو در easy_localization ست می‌کنیم
    await context.setLocale(lang.locale);

    // ۲. ذخیره در SharedPreferences برای دفعات بعدی
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        'selected_language', lang.locale.toLanguageTag());

    // ۳. برو به Login
    if (context.mounted) context.go(AppRoutes.login);
  }
}

// ── آیتم یک زبان در لیست ─────────────────────────────────
class _LanguageItem extends StatelessWidget {
  final _Language language;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _LanguageItem({
    required this.language,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark
                  ? AppColors.blue.withOpacity(0.15)
                  : AppColors.blue.withOpacity(0.06))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // پرچم
            ClipOval(
              child: Image.asset(
                language.flagAsset,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                // اگه فایل پیدا نشد، دایره رنگی نشون میده
                errorBuilder: (_, __, ___) => Container(
                  width: 40,
                  height: 40,
                  color: AppColors.lightBorder,
                  child: const Icon(Icons.flag, size: 20),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // نام زبان
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    language.name,
                    style: TextStyle(
                      fontFamily: language.isRtl ? 'Vazirmatn' : 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : AppColors.navy,
                    ),
                  ),
                  Text(
                    language.subtitle,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      color: isDark
                          ? Colors.white.withOpacity(0.45)
                          : AppColors.lightTextSecond,
                    ),
                  ),
                ],
              ),
            ),

            // آیکون انتخاب یا فلش
            isSelected
                ? Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      color: AppColors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 16,
                    ),
                  )
                : Icon(
                    Icons.chevron_right,
                    color: isDark
                        ? Colors.white.withOpacity(0.3)
                        : AppColors.lightTextHint,
                    size: 22,
                  ),
          ],
        ),
      ),
    );
  }
}
