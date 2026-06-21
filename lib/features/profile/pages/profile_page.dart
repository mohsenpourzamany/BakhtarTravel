import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../../../shared/widgets/avatar_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  /// بعد از برگشتن از Personal Information (که ممکنه اطلاعات عوض شده باشه)
  /// یا بعد از آپلود عکس جدید، صفحه رو رفرش می‌کنیم.
  void _refresh() => setState(() {});

  Future<void> _goToPersonalInfo() async {
    await context.push(AppRoutes.personalInfo);
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = Supabase.instance.client.auth.currentUser;
    final displayName = (user?.userMetadata?['full_name'] as String?) ?? 'Guest User';
    final email = user?.email ?? 'Not signed in';
    final phone = (user?.userMetadata?['phone'] as String?) ?? '';

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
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
                        height: 34, fit: BoxFit.contain, alignment: Alignment.centerLeft),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      InkWell(
                        onTap: () => context.push(AppRoutes.notifications),
                        child: Icon(Icons.notifications_outlined,
                            size: 22, color: isDark ? Colors.white : AppColors.navy),
                      ),
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                          child: const Text('3',
                              style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت پروفایل ──
                    InkWell(
                      onTap: _goToPersonalInfo,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkSurface : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                        ),
                        child: Row(
                          children: [
                            AvatarPicker(radius: 28, onUploaded: _refresh),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(displayName,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text(email,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 11,
                                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                      )),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      if (phone.isNotEmpty)
                                        Text(phone,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: isDark ? Colors.white70 : AppColors.navy,
                                            )),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding:
                                            const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: AppColors.successBg,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: const [
                                            Icon(Icons.check_circle, size: 10, color: AppColors.success),
                                            SizedBox(width: 2),
                                            Text('Verified',
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 9,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.success,
                                                )),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Icon(Icons.chevron_right,
                                size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Bakhtar Rewards ──
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                            child: const Icon(Icons.workspace_premium_outlined,
                                color: Colors.white, size: 18),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Bakhtar Rewards',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('Member since May 2024',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text('2,450',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                              Text('Points',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9.5,
                                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                  )),
                            ],
                          ),
                          Icon(Icons.chevron_right,
                              size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Account',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _MenuGroup(isDark: isDark, items: [
                      _MenuItem(
                          icon: Icons.person_outline,
                          title: 'Personal Information',
                          sub: 'Manage your personal details',
                          onTap: () => context.push(AppRoutes.personalInfo)),
                      _MenuItem(
                          icon: Icons.description_outlined,
                          title: 'Travel Documents',
                          sub: 'Add and manage your documents',
                          onTap: () => context.push(AppRoutes.travelDocuments)),
                      _MenuItem(
                          icon: Icons.credit_card_outlined,
                          title: 'Payment Methods',
                          sub: 'Manage your saved payment methods',
                          onTap: () => context.push(AppRoutes.paymentMethods)),
                      _MenuItem(
                          icon: Icons.contact_page_outlined,
                          title: 'Address Book',
                          sub: 'Manage your addresses',
                          onTap: () => context.push(AppRoutes.addressBook)),
                      _MenuItem(
                          icon: Icons.tune,
                          title: 'Preferences',
                          sub: 'Manage your travel preferences',
                          onTap: () {}),
                    ]),

                    const SizedBox(height: 18),

                    Text('Support & Settings',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _MenuGroup(isDark: isDark, items: [
                      _MenuItem(
                          icon: Icons.help_outline,
                          title: 'Help Center',
                          onTap: () => context.push(AppRoutes.supportChat)),
                      _MenuItem(
                          icon: Icons.settings_outlined,
                          title: 'App Settings',
                          sub: 'Language, currency, appearance & more',
                          onTap: () => context.push(AppRoutes.settings)),
                      _MenuItem(
                          icon: Icons.shield_outlined,
                          title: 'Privacy Policy',
                          onTap: () {}),
                      _MenuItem(
                          icon: Icons.logout,
                          title: 'Log Out',
                          isDestructive: true,
                          onTap: () => _confirmLogout(context)),
                    ]),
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
            child: const Text('Cancel', style: TextStyle(fontFamily: 'Poppins')),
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
                style: TextStyle(fontFamily: 'Poppins', color: AppColors.error)),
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
  final bool isDestructive;
  final VoidCallback onTap;

  const _MenuItem({
    required this.icon,
    required this.title,
    this.sub,
    this.isDestructive = false,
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
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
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
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    children: [
                      Icon(item.icon,
                          size: 19,
                          color: item.isDestructive
                              ? AppColors.error
                              : (isDark ? AppColors.sky : AppColors.blue)),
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
                                  color: item.isDestructive
                                      ? AppColors.error
                                      : (isDark ? Colors.white : AppColors.navy),
                                )),
                            if (item.sub != null)
                              Text(item.sub!,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10,
                                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                  )),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right,
                          size: 17, color: isDark ? Colors.white24 : AppColors.lightTextHint),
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
    );
  }
}
