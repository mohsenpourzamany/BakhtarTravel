import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

final termsAgreedProvider = StateProvider<bool>((ref) => false);

class TermsPage extends ConsumerWidget {
  const TermsPage({super.key});

  static const _sections = [
    (
      Icons.description_outlined,
      '1. Acceptance of Terms',
      'By accessing or using the Bakhtar Travel app, you agree to be bound by these Terms & Conditions.'
    ),
    (
      Icons.calendar_today_outlined,
      '2. Booking and Payments',
      'All bookings are subject to availability and confirmation. Payments must be made in full at the time of booking.'
    ),
    (
      Icons.flight_outlined,
      '3. Cancellations and Refunds',
      'Cancellation and refund policies vary by service provider. Please review the specific terms before booking.'
    ),
    (
      Icons.work_outline,
      '4. User Responsibilities',
      'You agree to provide accurate information and use the app only for lawful purposes.'
    ),
    (
      Icons.shield_outlined,
      '5. Limitation of Liability',
      'Bakhtar Travel is not liable for any indirect or incidental damages arising from the use of our services.'
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final agreed = ref.watch(termsAgreedProvider);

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
                  Text('Terms & Conditions',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Please read these terms and conditions carefully.',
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
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_outlined, color: AppColors.blue, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Your trust is important to us',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('These terms outline your rights and our responsibilities.',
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

                    const SizedBox(height: 14),

                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: _sections.asMap().entries.map((entry) {
                          final isLast = entry.key == _sections.length - 1;
                          final section = entry.value;
                          return Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(14),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                      Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? AppColors.blue.withOpacity(0.18)
                                              : AppColors.infoBg,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Icon(section.$1,
                                            size: 17, color: isDark ? AppColors.sky : AppColors.blue),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(section.$2,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: isDark ? Colors.white : AppColors.navy,
                                                )),
                                            Text(section.$3,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 11,
                                                  height: 1.4,
                                                  color: isDark
                                                      ? Colors.white60
                                                      : AppColors.lightTextSecond,
                                                )),
                                          ],
                                        ),
                                      ),
                                    ],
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

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, color: AppColors.blue, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Changes to Terms',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(
                                    'We may update these terms from time to time. Continued use of the app constitutes acceptance of the updated terms.',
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

                    const SizedBox(height: 12),

                    InkWell(
                      onTap: () => ref.read(termsAgreedProvider.notifier).state = !agreed,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: agreed,
                              onChanged: (v) => ref.read(termsAgreedProvider.notifier).state = v ?? false,
                              activeColor: AppColors.blue,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('I have read and agree to the Terms & Conditions',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  color: isDark ? Colors.white70 : AppColors.navy,
                                )),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: agreed ? () => context.pop() : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor:
                              isDark ? AppColors.darkSurface2 : AppColors.lightBorder,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('I Agree',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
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
