import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../../../shared/widgets/avatar_picker.dart';

class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({super.key});

  @override
  State<PersonalInformationPage> createState() => _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  /// بعد از برگشتن از صفحه Edit، اطلاعات تازه از Supabase خونده می‌شه
  Future<void> _goToEdit() async {
    final updated = await context.push<bool>(AppRoutes.editPersonalInfo);
    if (updated == true && mounted) {
      setState(() {}); // رفرش صفحه تا مقادیر جدید از currentUser نشون داده بشه
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = Supabase.instance.client.auth.currentUser;
    final meta = user?.userMetadata ?? {};

    // ── داده‌های واقعی کاربر، با fallback به مقدار نمونه طبق طراحی ──
    final fullName = (meta['full_name'] as String?) ?? 'Ahmad Rezai';
    final email = user?.email ?? 'ahmad.rezai@email.com';
    final phone = (meta['phone'] as String?) ?? '+93 70 123 4567';
    final dob = (meta['date_of_birth'] as String?) ?? '12 Jan 1995';
    final gender = (meta['gender'] as String?) ?? 'Male';
    final nationality = (meta['nationality'] as String?) ?? 'Afghan';
    final language = (meta['preferred_language'] as String?) ?? 'English';
    final memberSince = _formatMemberSince(user?.createdAt);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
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
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      InkWell(
                        onTap: () => context.push(AppRoutes.notifications),
                        child: Icon(Icons.notifications_outlined,
                            size: 21, color: isDark ? Colors.white : AppColors.navy),
                      ),
                      Positioned(
                        right: -1,
                        top: -1,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Personal Information',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Manage your personal details and preferences',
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
                    // ── کارت پروفایل ──
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        children: [
                          AvatarPicker(radius: 32, onUploaded: () => setState(() {})),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(fullName,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                            color: isDark ? Colors.white : AppColors.navy,
                                          )),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: AppColors.successBg,
                                        borderRadius: BorderRadius.circular(7),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: const [
                                          Icon(Icons.check_circle, size: 11, color: AppColors.success),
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
                                Text(email,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_outlined,
                                        size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 4),
                                    Text('Member since $memberSince',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10,
                                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
                            child: Row(
                              children: [
                                Icon(Icons.person_outline, size: 17, color: isDark ? AppColors.sky : AppColors.blue),
                                const SizedBox(width: 8),
                                Text('Personal Details',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                              ],
                            ),
                          ),
                          Divider(height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          _DetailRow(icon: Icons.person_outline, label: 'Full Name', value: fullName, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.email_outlined, label: 'Email Address', value: email, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.phone_outlined, label: 'Phone Number', value: phone, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.calendar_today_outlined, label: 'Date of Birth', value: dob, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.wc_outlined, label: 'Gender', value: gender, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.badge_outlined, label: 'Nationality', value: nationality, isDark: isDark, onTap: _goToEdit),
                          _DetailRow(icon: Icons.language, label: 'Language', value: language, isDark: isDark, isLast: true, onTap: _goToEdit),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: _goToEdit,
                        icon: const Icon(Icons.edit_outlined, size: 16, color: Colors.white),
                        label: const Text('Edit Information',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            )),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
        tabs: const ['home', 'flights', 'hotels', 'tours', 'profile'],
      ),
    );
  }

  /// user.createdAt در Supabase یک String به فرمت ISO 8601 هست، نه DateTime؛
  /// برای همین اینجا با DateTime.tryParse تبدیلش می‌کنیم.
  static String _formatMemberSince(String? isoDateString) {
    final date = isoDateString != null ? DateTime.tryParse(isoDateString) : null;
    if (date == null) return 'July 2023';
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;
  final bool isLast;
  final VoidCallback onTap;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    this.isLast = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                const SizedBox(width: 10),
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                const Spacer(),
                Flexible(
                  child: Text(value,
                      textAlign: TextAlign.end,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                      )),
                ),
                const SizedBox(width: 4),
                Icon(Icons.chevron_right, size: 16, color: isDark ? Colors.white24 : AppColors.lightTextHint),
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
  }
}
