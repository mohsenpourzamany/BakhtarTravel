import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

class _AppLanguage {
  final String code;       // EN / AR / FA / TR / RU
  final String nativeName; // English / العربية / فارسی / Türkçe / Русский
  final String englishName;
  final Locale locale;
  final Color avatarColor;

  const _AppLanguage({
    required this.code,
    required this.nativeName,
    required this.englishName,
    required this.locale,
    required this.avatarColor,
  });
}

// ── طبق طراحی: English, Arabic, Persian, Turkish, Russian ──
// نکته: Turkish (tr) در main.dart به supportedLocales اضافه نشده بود؛
// برای جلوگیری از خطا، فعلاً به en بازمی‌گردیم وقتی tr انتخاب بشه (fallback).
// وقتی فایل ترجمه tr-TR.json رو ساختیم، می‌تونیم کامل اضافه‌اش کنیم.
const List<_AppLanguage> _languages = [
  _AppLanguage(
    code: 'EN',
    nativeName: 'English',
    englishName: 'English',
    locale: Locale('en', 'US'),
    avatarColor: AppColors.blue,
  ),
  _AppLanguage(
    code: 'AR',
    nativeName: 'العربية',
    englishName: 'Arabic',
    locale: Locale('ar', 'AE'),
    avatarColor: AppColors.success,
  ),
  _AppLanguage(
    code: 'FA',
    nativeName: 'فارسی',
    englishName: 'Persian',
    locale: Locale('fa', 'IR'),
    avatarColor: Color(0xFF9C6FE4),
  ),
  _AppLanguage(
    code: 'TR',
    nativeName: 'Türkçe',
    englishName: 'Turkish',
    locale: Locale('en', 'US'), // ── فعلاً فایل ترجمه ترکی نداریم؛ fallback به en
    avatarColor: AppColors.error,
  ),
  _AppLanguage(
    code: 'RU',
    nativeName: 'Русский',
    englishName: 'Russian',
    locale: Locale('ru', 'RU'),
    avatarColor: AppColors.gold,
  ),
];

final selectedLanguageIndexProvider = StateProvider<int>((ref) => 0);

class LanguageSettingsPage extends ConsumerStatefulWidget {
  const LanguageSettingsPage({super.key});

  @override
  ConsumerState<LanguageSettingsPage> createState() => _LanguageSettingsPageState();
}

class _LanguageSettingsPageState extends ConsumerState<LanguageSettingsPage> {
  @override
  void initState() {
    super.initState();
    // ── مقدار اولیه رو از زبان فعلی اپ تشخیص بده ──
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final currentLocale = context.locale;
      final index = _languages.indexWhere((l) => l.locale.languageCode == currentLocale.languageCode);
      if (index != -1) {
        ref.read(selectedLanguageIndexProvider.notifier).state = index;
      }
    });
  }

  Future<void> _onApply(BuildContext context) async {
    final selectedIndex = ref.read(selectedLanguageIndexProvider);
    final lang = _languages[selectedIndex];

    // ── تغییر زبان در easy_localization ──
    await context.setLocale(lang.locale);

    // ── ذخیره برای دفعات بعدی ──
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_language', lang.locale.toLanguageTag());

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Language changed to ${lang.englishName}',
              style: const TextStyle(fontFamily: 'Poppins')),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedIndex = ref.watch(selectedLanguageIndexProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر ──
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : AppColors.navy),
                  ),
                  Expanded(
                    child: Center(
                      child: Image.asset('assets/logos/BakhtarTravelLogo-.png',
                          height: 32, fit: BoxFit.contain),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Language Settings',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Choose your preferred language',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: _languages.asMap().entries.map((entry) {
                          final isLast = entry.key == _languages.length - 1;
                          final lang = entry.value;
                          final isSelected = selectedIndex == entry.key;

                          return Column(
                            children: [
                              InkWell(
                                onTap: () =>
                                    ref.read(selectedLanguageIndexProvider.notifier).state = entry.key,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 18,
                                        backgroundColor: lang.avatarColor.withOpacity(0.15),
                                        child: Text(lang.code,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: lang.avatarColor,
                                            )),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(lang.nativeName,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: isDark ? Colors.white : AppColors.navy,
                                                )),
                                            Text(lang.englishName,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 11,
                                                  color: isDark
                                                      ? Colors.white38
                                                      : AppColors.lightTextSecond,
                                                )),
                                          ],
                                        ),
                                      ),
                                      Radio<int>(
                                        value: entry.key,
                                        groupValue: selectedIndex,
                                        activeColor: AppColors.blue,
                                        onChanged: (v) => ref
                                            .read(selectedLanguageIndexProvider.notifier)
                                            .state = v!,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              if (!isLast)
                                Divider(
                                    height: 1,
                                    indent: 14,
                                    endIndent: 14,
                                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ],
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline, color: AppColors.blue, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Change Language',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                const SizedBox(height: 2),
                                Text('Changes will be applied across the app.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                                    )),
                                Text('You may need to restart the app to see all changes.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () => _onApply(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Apply Language',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w600,
                            )),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'profile',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'bookings', 'profile'],
      ),
    );
  }
}
