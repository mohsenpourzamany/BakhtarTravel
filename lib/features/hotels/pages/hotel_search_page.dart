import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

final hotelTopTabProvider = StateProvider<int>((ref) => 0); // 0=Hotels
final travelPurposeProvider = StateProvider<int>((ref) => 0); // 0=Leisure, 1=Business

class HotelSearchPage extends ConsumerWidget {
  const HotelSearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topTab = ref.watch(hotelTopTabProvider);
    final purpose = ref.watch(travelPurposeProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر: منو + لوگو + تماس + پروفایل ──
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

            // ── تب‌ها: Hotels/Flights/Holidays/Cars ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _MainTab(
                    label: 'Hotels',
                    icon: Icons.apartment_outlined,
                    isActive: topTab == 0,
                    isDark: isDark,
                    onTap: () => ref.read(hotelTopTabProvider.notifier).state = 0,
                  ),
                  const SizedBox(width: 18),
                  _MainTab(
                    label: 'Flights',
                    icon: Icons.flight_outlined,
                    isActive: topTab == 1,
                    isDark: isDark,
                    onTap: () => context.pushReplacement(AppRoutes.flightSearch),
                  ),
                  const SizedBox(width: 18),
                  _MainTab(
                    label: 'Holidays',
                    icon: Icons.card_giftcard_outlined,
                    isActive: topTab == 2,
                    isDark: isDark,
                    onTap: () => ref.read(hotelTopTabProvider.notifier).state = 2,
                  ),
                  const SizedBox(width: 18),
                  _MainTab(
                    label: 'Cars',
                    icon: Icons.directions_car_outlined,
                    isActive: topTab == 3,
                    isDark: isDark,
                    onTap: () => ref.read(hotelTopTabProvider.notifier).state = 3,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Search Hotels',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          Text('Find the best hotels for your next stay',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                              )),

                          const SizedBox(height: 16),

                          // ── Destination ──
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.location_on_outlined,
                                    size: 18,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Destination',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 10,
                                            color: isDark
                                                ? Colors.white38
                                                : AppColors.lightTextHint,
                                          )),
                                      Text('Where are you going?',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 13,
                                            color: isDark
                                                ? Colors.white38
                                                : AppColors.lightTextHint,
                                          )),
                                    ],
                                  ),
                                ),
                                Icon(Icons.my_location,
                                    size: 17, color: isDark ? AppColors.sky : AppColors.blue),
                              ],
                            ),
                          ),

                          const SizedBox(height: 10),

                          // ── Check-in / Check-out ──
                          Row(
                            children: [
                              Expanded(
                                child: _DateBox(
                                    isDark: isDark, label: 'Check-in', value: '12 Jun, 2024'),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _DateBox(
                                    isDark: isDark, label: 'Check-out', value: '14 Jun, 2024'),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ── Guests & Rooms ──
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.person_outline,
                                    size: 18,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Guests & Rooms',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 10,
                                            color: isDark
                                                ? Colors.white38
                                                : AppColors.lightTextHint,
                                          )),
                                      Text('2 Guests, 1 Room',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: isDark ? Colors.white : AppColors.navy,
                                          )),
                                    ],
                                  ),
                                ),
                                Icon(Icons.keyboard_arrow_down,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint),
                              ],
                            ),
                          ),

                          const SizedBox(height: 10),

                          // ── Purpose of travel ──
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.sell_outlined,
                                        size: 16,
                                        color: isDark
                                            ? Colors.white38
                                            : AppColors.lightTextHint),
                                    const SizedBox(width: 6),
                                    Text('Purpose of travel (optional)',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11,
                                          color: isDark
                                              ? Colors.white54
                                              : AppColors.lightTextSecond,
                                        )),
                                    const SizedBox(width: 4),
                                    Icon(Icons.info_outline,
                                        size: 13,
                                        color: isDark
                                            ? Colors.white24
                                            : AppColors.lightTextHint),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    _PurposeRadio(
                                      label: 'Leisure',
                                      isSelected: purpose == 0,
                                      isDark: isDark,
                                      onTap: () =>
                                          ref.read(travelPurposeProvider.notifier).state = 0,
                                    ),
                                    const SizedBox(width: 22),
                                    _PurposeRadio(
                                      label: 'Business',
                                      isSelected: purpose == 1,
                                      isDark: isDark,
                                      onTap: () =>
                                          ref.read(travelPurposeProvider.notifier).state = 1,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 14),

                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () => context.push(AppRoutes.hotelResults),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Search Hotels',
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

                    const SizedBox(height: 14),

                    // ── باکس مزایا ──
                    Row(
                      children: [
                        _PerkItem(
                            icon: Icons.shield_outlined,
                            title: 'Best Price Guarantee',
                            sub: 'Find a lower price? We\'ll match it',
                            isDark: isDark),
                        const SizedBox(width: 8),
                        _PerkItem(
                            icon: Icons.event_busy_outlined,
                            title: 'Free Cancellation',
                            sub: 'On most rooms',
                            isDark: isDark),
                        const SizedBox(width: 8),
                        _PerkItem(
                            icon: Icons.lock_outline,
                            title: 'Secure Booking',
                            sub: 'Book with confidence',
                            isDark: isDark),
                      ],
                    ),

                    const SizedBox(height: 20),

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
                        Text('View all',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ],
                    ),

                    const SizedBox(height: 10),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.25,
                      children: [
                        _DestGridCard(
                            city: 'Dubai',
                            price: '\$68',
                            url:
                                'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=400'),
                        _DestGridCard(
                            city: 'Istanbul',
                            price: '\$55',
                            url:
                                'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=400'),
                        _DestGridCard(
                            city: 'Bangkok',
                            price: '\$35',
                            url:
                                'https://images.unsplash.com/photo-1508009603885-50cf7c579365?w=400'),
                        _DestGridCard(
                            city: 'London',
                            price: '\$75',
                            url:
                                'https://images.unsplash.com/photo-1513635269975-59663e0ac1ad?w=400'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _MainTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _MainTab({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.blue : (isDark ? Colors.white38 : AppColors.lightTextSecond);
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 4),
              Text(label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: color,
                  )),
            ],
          ),
          const SizedBox(height: 6),
          Container(height: 2, width: 44, color: isActive ? AppColors.blue : Colors.transparent),
        ],
      ),
    );
  }
}

class _DateBox extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;

  const _DateBox({required this.isDark, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(Icons.calendar_today_outlined,
              size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Text(value,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PurposeRadio extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _PurposeRadio({
    required this.label,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.blue
                    : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                width: 1.5,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                          color: AppColors.blue, shape: BoxShape.circle),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.5,
                color: isDark ? Colors.white : AppColors.navy,
              )),
        ],
      ),
    );
  }
}

class _PerkItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final bool isDark;

  const _PerkItem({required this.icon, required this.title, required this.sub, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: AppColors.blue),
            const SizedBox(height: 4),
            Text(title,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 9.5,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.navy,
                )),
            Text(sub,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 8,
                  color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                )),
          ],
        ),
      ),
    );
  }
}

class _DestGridCard extends StatelessWidget {
  final String city;
  final String price;
  final String url;

  const _DestGridCard({required this.city, required this.price, required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(url, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(color: AppColors.lightBorder)),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(city,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      )),
                  Row(
                    children: [
                      const Text('From ',
                          style: TextStyle(
                              fontFamily: 'Poppins', fontSize: 9.5, color: Colors.white70)),
                      Text(price,
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.gold,
                          )),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
