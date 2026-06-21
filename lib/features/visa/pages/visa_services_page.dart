import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/visa_model.dart';

final visaFilterProvider = StateProvider<int>((ref) => 0); // 0=All Visas

class VisaServicesPage extends ConsumerWidget {
  const VisaServicesPage({super.key});

  static const _filters = ['All Visas', 'Popular', 'Tourist', 'Business', 'Transit', 'More'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filter = ref.watch(visaFilterProvider);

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
                  IconButton(
                    onPressed: () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go(AppRoutes.home);
                      }
                    },
                    icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : AppColors.navy),
                  ),
                  Expanded(
                    child: Center(
                      child: Image.asset('assets/logos/BakhtarTravelLogo-.png',
                          height: 32, fit: BoxFit.contain),
                    ),
                  ),
                  Icon(Icons.call_outlined, size: 20, color: isDark ? Colors.white : AppColors.navy),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () => context.push(AppRoutes.profile),
                    child: Icon(Icons.person_outline,
                        size: 20, color: isDark ? Colors.white : AppColors.navy),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Visa Services',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Fast, reliable and hassle-free visa services',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    // ── جستجو + فیلتر ──
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.search,
                                    size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: TextField(
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: 'Search visa by country...',
                                      hintStyle: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12.5,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                      ),
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding: const EdgeInsets.symmetric(vertical: 13),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkSurface : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.tune,
                                  size: 16, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                              const SizedBox(width: 5),
                              Text('Filter',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: isDark ? Colors.white70 : AppColors.lightTextSecond,
                                  )),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      height: 34,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final isActive = filter == index;
                          return InkWell(
                            onTap: () => ref.read(visaFilterProvider.notifier).state = index,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              decoration: BoxDecoration(
                                color: isActive
                                    ? AppColors.blue
                                    : (isDark ? AppColors.darkSurface : Colors.white),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isActive
                                      ? AppColors.blue
                                      : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(_filters[index],
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: isActive
                                            ? Colors.white
                                            : (isDark ? Colors.white70 : AppColors.lightTextSecond),
                                      )),
                                  if (_filters[index] == 'More')
                                    Icon(Icons.keyboard_arrow_down,
                                        size: 15,
                                        color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── باکس مزایا — ۲x۲ گرید ──
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 2.6,
                      children: [
                        _BenefitChip(
                            icon: Icons.headset_mic_outlined,
                            title: 'Expert Support',
                            sub: '24/7 assistance',
                            isDark: isDark),
                        _BenefitChip(
                            icon: Icons.bolt_outlined,
                            title: 'Fast Processing',
                            sub: 'Quick & reliable',
                            isDark: isDark),
                        _BenefitChip(
                            icon: Icons.shield_outlined,
                            title: 'Secure Payment',
                            sub: '100% secure',
                            isDark: isDark),
                        _BenefitChip(
                            icon: Icons.verified_outlined,
                            title: 'Success Guarantee',
                            sub: 'High approval rate',
                            isDark: isDark),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Popular Destinations',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Row(
                          children: [
                            Text('View all',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  color: isDark ? AppColors.sky : AppColors.blue,
                                )),
                            Icon(Icons.chevron_right,
                                size: 14, color: isDark ? AppColors.sky : AppColors.blue),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ...mockVisas.map((visa) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _VisaCard(
                            visa: visa,
                            isDark: isDark,
                            onApply: () => context.push('${AppRoutes.visaApplication}?id=${visa.id}'),
                          ),
                        )),

                    const SizedBox(height: 6),

                    // ── Need help choosing ──
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: AppColors.blue.withOpacity(0.15),
                            child: const Icon(Icons.assignment_outlined, color: AppColors.blue, size: 18),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Need help choosing the right visa?',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(
                                    'Our visa experts are here to assist you with the best options for your travel.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          ElevatedButton(
                            onPressed: () => context.push(AppRoutes.contact),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark ? AppColors.darkSurface2 : Colors.white,
                              foregroundColor: isDark ? Colors.white : AppColors.navy,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Text('Contact Us',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                )),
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
      bottomNavigationBar: MainBottomNav(activeTab: 'visa', isDark: isDark),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _BenefitChip extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final bool isDark;

  const _BenefitChip({required this.icon, required this.title, required this.sub, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: isDark ? AppColors.sky : AppColors.blue),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text(sub,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 8.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VisaCard extends StatelessWidget {
  final VisaModel visa;
  final bool isDark;
  final VoidCallback onApply;

  const _VisaCard({required this.visa, required this.isDark, required this.onApply});

  String get _stayLabel {
    if (visa.stayDays >= 180) return '${(visa.stayDays / 30).round()} Months';
    return '${visa.stayDays} Days';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              visa.imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(width: 70, height: 70, color: AppColors.lightBorder),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(visa.country,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text('${visa.visaType}  •  $_stayLabel  •  ${visa.entryType}',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                    )),
                const SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.access_time,
                        size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                    const SizedBox(width: 3),
                    Text(visa.processingTime,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),
                  ],
                ),
                if (visa.highSuccessRate)
                  Row(
                    children: [
                      const Icon(Icons.check_circle, size: 11, color: AppColors.success),
                      const SizedBox(width: 3),
                      Text('High Success Rate',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9.5,
                            color: AppColors.success,
                          )),
                    ],
                  ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('From',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9,
                    color: isDark ? Colors.white38 : AppColors.lightTextHint,
                  )),
              Text('\$${visa.price.toInt()}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue,
                  )),
              const SizedBox(height: 6),
              ElevatedButton(
                onPressed: onApply,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Apply Now',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    )),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
