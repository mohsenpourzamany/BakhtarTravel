import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('About Us',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Your trusted travel partner',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),

                    const SizedBox(height: 14),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
                        height: 170,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(height: 170, color: AppColors.lightBorder),
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Who We Are',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 6),
                    Text(
                      'Bakhtar Travel & Tourism L.L.C is a premier travel agency committed to making your journeys seamless, memorable, and affordable. With years of experience in the travel industry, we provide a wide range of services tailored to meet the needs of every traveler.',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5,
                        height: 1.6,
                        color: isDark ? Colors.white70 : AppColors.navy,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          _ValueRow(
                            icon: Icons.track_changes_outlined,
                            title: 'Our Mission',
                            body:
                                'To deliver exceptional travel experiences through reliable services and customer satisfaction.',
                            isDark: isDark,
                          ),
                          Divider(
                              height: 1,
                              indent: 14,
                              endIndent: 14,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          _ValueRow(
                            icon: Icons.visibility_outlined,
                            title: 'Our Vision',
                            body: 'To be the most trusted travel partner in the region and beyond.',
                            isDark: isDark,
                          ),
                          Divider(
                              height: 1,
                              indent: 14,
                              endIndent: 14,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          _ValueRow(
                            icon: Icons.favorite_outline,
                            title: 'Our Values',
                            body:
                                'Integrity, professionalism, innovation, and customer care are at the heart of everything we do.',
                            isDark: isDark,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Why Choose Bakhtar Travel?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 10),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.5,
                      children: [
                        _WhyCard(icon: Icons.shield_outlined, label: 'Best Price\nGuarantee', isDark: isDark),
                        _WhyCard(icon: Icons.headset_mic_outlined, label: '24/7 Customer\nSupport', isDark: isDark),
                        _WhyCard(icon: Icons.tune, label: 'Wide Range of\nServices', isDark: isDark),
                        _WhyCard(icon: Icons.groups_outlined, label: 'Trusted by\nThousands', isDark: isDark),
                      ],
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

class _ValueRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final bool isDark;

  const _ValueRow({required this.icon, required this.title, required this.body, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isDark ? AppColors.blue.withOpacity(0.18) : AppColors.infoBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: isDark ? AppColors.sky : AppColors.blue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text(body,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      height: 1.4,
                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WhyCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDark;

  const _WhyCard({required this.icon, required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: isDark ? AppColors.sky : AppColors.blue),
          const SizedBox(height: 6),
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                height: 1.3,
                color: isDark ? Colors.white : AppColors.navy,
              )),
        ],
      ),
    );
  }
}
