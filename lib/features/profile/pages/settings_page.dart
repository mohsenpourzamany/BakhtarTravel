import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../../../main.dart' show themeProvider;
import '../../../shared/widgets/currency_sheet.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeMode = ref.watch(themeProvider);
    final appearanceLabel =
        themeMode == ThemeMode.dark ? 'Dark Mode' : 'Light Mode';
    final currency = ref.watch(selectedCurrencyProvider);

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Image.asset('assets/logos/BakhtarTravelLogo-.png',
                        height: 34,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerLeft),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Settings',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Manage your preferences and app settings',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color:
                            isDark ? Colors.white54 : AppColors.lightTextSecond,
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
                    Text('Preferences',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _MenuGroup(isDark: isDark, items: [
                      _MenuItem(
                          icon: Icons.language,
                          title: 'Language',
                          trailing: 'English (US)',
                          onTap: () =>
                              context.push(AppRoutes.languageSettings)),
                      _MenuItem(
                          icon: Icons.attach_money,
                          title: 'Currency',
                          trailing: currency.label,
                          onTap: () => showCurrencySheet(context, ref)),
                      _MenuItem(
                          icon: Icons.notifications_outlined,
                          title: 'Notifications',
                          sub: 'Manage notification preferences',
                          onTap: () {}),
                      _MenuItem(
                          icon: Icons.dark_mode_outlined,
                          title: 'Appearance',
                          trailing: appearanceLabel,
                          onTap: () => context.push(AppRoutes.themeSettings)),
                    ]),

                    const SizedBox(height: 18),

                    Text('General',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _MenuGroup(isDark: isDark, items: [
                      _MenuItem(
                          icon: Icons.shield_outlined,
                          title: 'Privacy Policy',
                          onTap: () {}),
                      _MenuItem(
                          icon: Icons.description_outlined,
                          title: 'Terms & Conditions',
                          onTap: () => context.push(AppRoutes.terms)),
                      _MenuItem(
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          onTap: () => context.push(AppRoutes.supportChat)),
                      _MenuItem(
                          icon: Icons.info_outline,
                          title: 'About Bakhtar Travel',
                          onTap: () => context.push(AppRoutes.about)),
                    ]),

                    const SizedBox(height: 18),

                    // ── دکمه Log Out (outline قرمز، طبق طراحی) ──
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => _confirmLogout(context),
                        icon: const Icon(Icons.logout,
                            size: 16, color: AppColors.error),
                        label: const Text('Log Out',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.error,
                            )),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.error),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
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
        tabs: const [
          'home',
          'flights',
          'hotels',
          'tours',
          'transfer',
          'bookings',
          'profile'
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Log Out', style: TextStyle(fontFamily: 'Poppins')),
        content: const Text('Are you sure you want to log out?',
            style: TextStyle(fontFamily: 'Poppins')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(fontFamily: 'Poppins')),
          ),
          TextButton(
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              if (ctx.mounted) {
                Navigator.pop(ctx);
                context.go(AppRoutes.home);
              }
            },
            child: const Text('Log Out',
                style:
                    TextStyle(fontFamily: 'Poppins', color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _MenuItem {
  final IconData icon;
  final String title;
  final String? sub;
  final String? trailing;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.sub,
    this.trailing,
    required this.onTap,
  });
}

class _MenuGroup extends StatelessWidget {
  final bool isDark;
  final List<_MenuItem> items;

  const _MenuGroup({required this.isDark, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          final item = entry.value;
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    children: [
                      Icon(item.icon,
                          size: 19,
                          color: isDark ? AppColors.sky : AppColors.blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white : AppColors.navy,
                                )),
                            if (item.sub != null)
                              Text(item.sub!,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10,
                                    color: isDark
                                        ? Colors.white38
                                        : AppColors.lightTextSecond,
                                  )),
                          ],
                        ),
                      ),
                      if (item.trailing != null)
                        Text(item.trailing!,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5,
                              color: isDark
                                  ? Colors.white54
                                  : AppColors.lightTextSecond,
                            )),
                      const SizedBox(width: 4),
                      Icon(Icons.chevron_right,
                          size: 17,
                          color: isDark
                              ? Colors.white24
                              : AppColors.lightTextHint),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                Divider(
                    height: 1,
                    indent: 14,
                    endIndent: 14,
                    color:
                        isDark ? AppColors.darkBorder : AppColors.lightBorder),
            ],
          );
        }).toList(),
      ),
    );
  }
}
