import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';

// ── تب فعلی (Flights / Hotels / Packages) ───────────────
final homeTabProvider = StateProvider<int>((ref) => 0);

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tab = ref.watch(homeTabProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Stack(
          children: [
            // ── بک‌گراند کوه‌ها فقط پشت هدر ──
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Opacity(
                opacity: isDark ? 0.35 : 0.25,
                child: Image.asset(
                  isDark
                      ? 'assets/images/BackgroundDarkBakhtar.png'
                      : 'assets/images/BackgroundLightBakhtar.png',
                  height: 230,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            CustomScrollView(
              slivers: [
                // ── هدر: لوگو + بل + پروفایل ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              'assets/logos/BakhtarTravelLogo-.png',
                              height: 40,
                              fit: BoxFit.contain,
                            ),
                            Row(
                              children: [
                                _NotificationBell(
                                  isDark: isDark,
                                  onTap: () => context.push(AppRoutes.notifications),
                                ),
                                const SizedBox(width: 10),
                                _ProfileAvatar(
                                  isDark: isDark,
                                  onTap: () => context.push(AppRoutes.profile),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // ── سلام + عنوان + Special Offers ──
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'Hello, Ahmad ',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 14,
                                          color: isDark
                                              ? Colors.white70
                                              : AppColors.lightTextSecond,
                                        ),
                                      ),
                                      const Text('👋', style: TextStyle(fontSize: 14)),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Where are you going next?',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            _SpecialOffersChip(isDark: isDark),
                          ],
                        ),

                        const SizedBox(height: 18),
                      ],
                    ),
                  ),
                ),

                // ── کارت جستجو ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── تب‌های Flights / Hotels / Packages ──
                          Row(
                            children: [
                              _HomeTab(
                                label: 'Flights',
                                icon: Icons.flight_outlined,
                                isActive: tab == 0,
                                isDark: isDark,
                                onTap: () => ref.read(homeTabProvider.notifier).state = 0,
                              ),
                              const SizedBox(width: 22),
                              _HomeTab(
                                label: 'Hotels',
                                icon: Icons.apartment_outlined,
                                isActive: tab == 1,
                                isDark: isDark,
                                onTap: () => ref.read(homeTabProvider.notifier).state = 1,
                              ),
                              const SizedBox(width: 22),
                              _HomeTab(
                                label: 'Packages',
                                icon: Icons.card_giftcard_outlined,
                                isActive: tab == 2,
                                isDark: isDark,
                                onTap: () => ref.read(homeTabProvider.notifier).state = 2,
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // ── From / To ──
                          Row(
                            children: [
                              Expanded(
                                child: _FieldBox(
                                  isDark: isDark,
                                  label: 'From',
                                  value: 'Kabul',
                                  sub: 'KBL',
                                  icon: Icons.flight_takeoff,
                                ),
                              ),
                              Container(
                                width: 36,
                                height: 36,
                                margin: const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  color: isDark
                                      ? AppColors.darkSurface2
                                      : AppColors.lightInputFill,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(Icons.swap_horiz,
                                    size: 18,
                                    color: isDark ? AppColors.sky : AppColors.blue),
                              ),
                              Expanded(
                                child: _FieldBox(
                                  isDark: isDark,
                                  label: 'To',
                                  value: 'Dubai',
                                  sub: 'DXB',
                                  icon: Icons.flight_land,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ── Departure / Return ──
                          Row(
                            children: [
                              Expanded(
                                child: _FieldBox(
                                  isDark: isDark,
                                  label: 'Departure',
                                  value: '12 Jun, 2024',
                                  icon: Icons.calendar_today_outlined,
                                  iconSize: 16,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _FieldBox(
                                  isDark: isDark,
                                  label: 'Return',
                                  value: '19 Jun, 2024',
                                  icon: Icons.calendar_today_outlined,
                                  iconSize: 16,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // ── Passengers & Class ──
                          _FieldBox(
                            isDark: isDark,
                            label: 'Passengers & Class',
                            value: '1 Passenger, Economy',
                            icon: Icons.person_outline,
                            trailing: Icon(Icons.keyboard_arrow_down,
                                color: isDark ? Colors.white38 : AppColors.lightTextHint),
                          ),

                          const SizedBox(height: 14),

                          // ── دکمه جستجو ──
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () => context.push(AppRoutes.flightSearch),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                'Search Flights',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Quick Actions ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionHeader(title: 'Quick Actions', isDark: isDark),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _QuickAction(
                              label: 'Hotels',
                              icon: Icons.apartment_rounded,
                              bgColor: AppColors.blue.withOpacity(isDark ? 0.18 : 0.1),
                              iconColor: AppColors.blue,
                              isDark: isDark,
                              onTap: () => context.push(AppRoutes.hotelSearch),
                            ),
                            _QuickAction(
                              label: 'Flight Status',
                              icon: Icons.flight_rounded,
                              bgColor: AppColors.gold.withOpacity(isDark ? 0.18 : 0.12),
                              iconColor: const Color(0xFFE0890C),
                              isDark: isDark,
                              onTap: () {},
                            ),
                            _QuickAction(
                              label: 'Visa Services',
                              icon: Icons.badge_outlined,
                              bgColor: const Color(0xFF9C6FE4)
                                  .withOpacity(isDark ? 0.18 : 0.1),
                              iconColor: const Color(0xFF9C6FE4),
                              isDark: isDark,
                              onTap: () => context.push(AppRoutes.visaServices),
                            ),
                            _QuickAction(
                              label: 'Car Rental',
                              icon: Icons.directions_car_filled_rounded,
                              bgColor: AppColors.success.withOpacity(isDark ? 0.18 : 0.1),
                              iconColor: AppColors.success,
                              isDark: isDark,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Popular Destinations ──
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                    child: _SectionHeader(title: 'Popular Destinations', isDark: isDark),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                      children: [
                        _DestinationCard(
                          city: 'Dubai',
                          price: '\$120',
                          imageUrl:
                              'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=400',
                        ),
                        const SizedBox(width: 12),
                        _DestinationCard(
                          city: 'Istanbul',
                          price: '\$150',
                          imageUrl:
                              'https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=400',
                        ),
                        const SizedBox(width: 12),
                        _DestinationCard(
                          city: 'Doha',
                          price: '\$130',
                          imageUrl:
                              'https://images.unsplash.com/photo-1518684079-3c830dcef090?w=400',
                        ),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 90)),
              ],
            ),
          ],
        ),
      ),

      // ── Bottom Navigation ──
      bottomNavigationBar: _HomeBottomNav(isDark: isDark),
    );
  }
}

// ════════════════════════════════════════════════════════
// ویجت‌های کمکی
// ════════════════════════════════════════════════════════

class _NotificationBell extends StatelessWidget {
  final bool isDark;
  final VoidCallback onTap;
  const _NotificationBell({required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(Icons.notifications_outlined,
              color: isDark ? Colors.white : AppColors.navy, size: 24),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.error,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  final bool isDark;
  final VoidCallback onTap;
  const _ProfileAvatar({required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.blue.withOpacity(0.15),
            child: Icon(Icons.person, size: 18, color: AppColors.blue),
          ),
          const SizedBox(width: 2),
          Icon(Icons.keyboard_arrow_down,
              size: 18, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
        ],
      ),
    );
  }
}

class _SpecialOffersChip extends StatelessWidget {
  final bool isDark;
  const _SpecialOffersChip({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: isDark ? AppColors.blue.withOpacity(0.2) : AppColors.infoBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.card_giftcard, size: 13, color: AppColors.blue),
          const SizedBox(width: 4),
          Text(
            'Special Offers',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.sky : AppColors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _HomeTab({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? AppColors.blue
        : (isDark ? Colors.white38 : AppColors.lightTextSecond);

    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            height: 2,
            width: 50,
            color: isActive ? AppColors.blue : Colors.transparent,
          ),
        ],
      ),
    );
  }
}

class _FieldBox extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final String? sub;
  final IconData icon;
  final double iconSize;
  final Widget? trailing;

  const _FieldBox({
    required this.isDark,
    required this.label,
    required this.value,
    this.sub,
    required this.icon,
    this.iconSize = 18,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon,
              size: iconSize, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: isDark ? Colors.white38 : AppColors.lightTextHint,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      value,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.navy,
                      ),
                    ),
                    if (sub != null) ...[
                      const SizedBox(width: 4),
                      Text(
                        sub!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final bool isDark;
  const _SectionHeader({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : AppColors.navy,
          ),
        ),
        Text(
          'View All',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: isDark ? AppColors.sky : AppColors.blue,
          ),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color bgColor;
  final Color iconColor;
  final bool isDark;
  final VoidCallback onTap;

  const _QuickAction({
    required this.label,
    required this.icon,
    required this.bgColor,
    required this.iconColor,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white70 : AppColors.navy,
            ),
          ),
        ],
      ),
    );
  }
}

class _DestinationCard extends StatelessWidget {
  final String city;
  final String price;
  final String imageUrl;

  const _DestinationCard({
    required this.city,
    required this.price,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        children: [
          Image.network(
            imageUrl,
            width: 150,
            height: 150,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 150,
              height: 150,
              color: AppColors.lightBorder,
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 18, 10, 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.65)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    city,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Row(
                    children: [
                      const Text(
                        'From ',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          color: Colors.white70,
                        ),
                      ),
                      Text(
                        price,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.gold,
                        ),
                      ),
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

class _HomeBottomNav extends StatelessWidget {
  final bool isDark;
  const _HomeBottomNav({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : Colors.white,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              _NavItem(icon: Icons.home_rounded, label: 'Home', isActive: true, isDark: isDark),
              _NavItem(
                  icon: Icons.calendar_today_outlined,
                  label: 'Bookings',
                  isActive: false,
                  isDark: isDark,
                  onTap: () => context.push(AppRoutes.myBookings)),
              _NavItem(
                  icon: Icons.map_outlined,
                  label: 'Trips',
                  isActive: false,
                  isDark: isDark),
              _NavItem(
                  icon: Icons.person_outline,
                  label: 'Profile',
                  isActive: false,
                  isDark: isDark,
                  onTap: () => context.push(AppRoutes.profile)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isDark;
  final VoidCallback? onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? AppColors.blue
        : (isDark ? Colors.white38 : AppColors.lightTextHint);

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
