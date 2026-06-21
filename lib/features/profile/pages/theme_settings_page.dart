import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../../../main.dart' show themeProvider;

class ThemeSettingsPage extends ConsumerWidget {
  const ThemeSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeMode = ref.watch(themeProvider);

    Future<void> setMode(ThemeMode mode) async {
      ref.read(themeProvider.notifier).state = mode;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('theme_mode', mode.name);
    }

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
                  Text('Appearance',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Customize how the app looks and feels',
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
                    Text('Theme Mode',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _ThemeOption(
                      icon: Icons.wb_sunny_outlined,
                      iconBg: AppColors.infoBg,
                      iconColor: AppColors.gold,
                      title: 'Light Mode',
                      subtitle: 'Use a light color theme',
                      isSelected: themeMode == ThemeMode.light,
                      isDark: isDark,
                      onTap: () => setMode(ThemeMode.light),
                    ),
                    const SizedBox(height: 10),
                    _ThemeOption(
                      icon: Icons.nightlight_round,
                      iconBg: AppColors.infoBg,
                      iconColor: AppColors.navy,
                      title: 'Dark Mode',
                      subtitle: 'Use a dark color theme',
                      isSelected: themeMode == ThemeMode.dark,
                      isDark: isDark,
                      onTap: () => setMode(ThemeMode.dark),
                    ),
                    const SizedBox(height: 10),
                    _ThemeOption(
                      icon: Icons.brightness_auto_outlined,
                      iconBg: AppColors.infoBg,
                      iconColor: AppColors.blue,
                      title: 'System Default',
                      subtitle: 'Automatically switch based on your device settings',
                      isSelected: themeMode == ThemeMode.system,
                      isDark: isDark,
                      onTap: () => setMode(ThemeMode.system),
                    ),

                    const SizedBox(height: 18),

                    Text('Preview',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(child: _PreviewCard(isDarkPreview: false)),
                        const SizedBox(width: 10),
                        Expanded(child: _PreviewCard(isDarkPreview: true)),
                      ],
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
                                Text('Auto Switch',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(
                                    "If you select System Default, the app will match your device's appearance settings.",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      height: 1.4,
                                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                        ],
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

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _ThemeOption extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? AppColors.blue : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: isSelected ? 1.6 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDark ? iconColor.withOpacity(0.18) : iconBg,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text(subtitle,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),
            Radio<bool>(
              value: true,
              groupValue: isSelected,
              activeColor: AppColors.blue,
              onChanged: (_) => onTap(),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewCard extends StatelessWidget {
  final bool isDarkPreview;
  const _PreviewCard({required this.isDarkPreview});

  @override
  Widget build(BuildContext context) {
    final bg = isDarkPreview ? AppColors.darkBackground : Colors.white;
    final textColor = isDarkPreview ? Colors.white : AppColors.navy;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDarkPreview ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('BAKHTAR',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.blue,
              )),
          const SizedBox(height: 6),
          Container(
            height: 44,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDarkPreview
                    ? [AppColors.navy, const Color(0xFF0B1A33)]
                    : [AppColors.lightBlue.withOpacity(0.3), Colors.white],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Icon(isDarkPreview ? Icons.nightlight_round : Icons.wb_sunny_outlined,
                  size: 18, color: isDarkPreview ? Colors.white70 : AppColors.gold),
            ),
          ),
          const SizedBox(height: 8),
          Container(height: 5, width: double.infinity, color: textColor.withOpacity(0.15)),
          const SizedBox(height: 4),
          Container(height: 5, width: 60, color: textColor.withOpacity(0.15)),
          const SizedBox(height: 8),
          Container(
            height: 18,
            decoration: BoxDecoration(color: AppColors.blue, borderRadius: BorderRadius.circular(5)),
          ),
        ],
      ),
    );
  }
}
