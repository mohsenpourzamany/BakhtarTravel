import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

// ── تب بالایی فعلی: Flights / Hotels / Packages ──────────
final searchTopTabProvider = StateProvider<int>((ref) => 0);
// ── نوع سفر: One Way / Round Trip / Multi-city ───────────
final tripTypeProvider = StateProvider<int>((ref) => 1); // پیش‌فرض طبق طراحی: One Way انتخابه (index 0)

class FlightSearchPage extends ConsumerWidget {
  const FlightSearchPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final topTab = ref.watch(searchTopTabProvider);
    final tripType = ref.watch(tripTypeProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [
          // ── بک‌گراند مسجد فقط پایین صفحه ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: isDark ? 0.55 : 0.35,
              child: Image.asset(
                isDark
                    ? 'assets/images/BackgroundDarkBakhtar.png'
                    : 'assets/images/BackgroundLightBakhtar.png',
                fit: BoxFit.cover,
                height: 280,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // ── هدر: برگشت + لوگو + سه‌نقطه ──
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          // اگه این صفحه از طریق تب پایین (context.go) باز شده باشه،
                          // هیچ چیزی برای pop کردن نیست؛ در این حالت می‌ریم Home.
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(AppRoutes.home);
                          }
                        },
                        icon: Icon(Icons.arrow_back,
                            color: isDark ? Colors.white : AppColors.navy),
                      ),
                      Expanded(
                        child: Center(
                          child: Image.asset(
                            'assets/logos/BakhtarTravelLogo-.png',
                            height: 32,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      Icon(Icons.more_horiz,
                          color: isDark ? Colors.white : AppColors.navy),
                    ],
                  ),
                ),

                // ── تب‌های بالا: Flights/Hotels/Packages ──
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _TopTab(
                        label: 'Flights',
                        icon: Icons.flight_outlined,
                        isActive: topTab == 0,
                        isDark: isDark,
                        onTap: () => ref.read(searchTopTabProvider.notifier).state = 0,
                      ),
                      const SizedBox(width: 22),
                      _TopTab(
                        label: 'Hotels',
                        icon: Icons.apartment_outlined,
                        isActive: topTab == 1,
                        isDark: isDark,
                        onTap: () {
                          ref.read(searchTopTabProvider.notifier).state = 1;
                          context.pushReplacement(AppRoutes.hotelSearch);
                        },
                      ),
                      const SizedBox(width: 22),
                      _TopTab(
                        label: 'Packages',
                        icon: Icons.card_giftcard_outlined,
                        isActive: topTab == 2,
                        isDark: isDark,
                        onTap: () => ref.read(searchTopTabProvider.notifier).state = 2,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── سوییچر نوع سفر ──
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkSurface2 : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            ),
                          ),
                          child: Row(
                            children: [
                              _TripTypeButton(
                                label: 'One Way',
                                isActive: tripType == 0,
                                onTap: () =>
                                    ref.read(tripTypeProvider.notifier).state = 0,
                              ),
                              _TripTypeButton(
                                label: 'Round Trip',
                                isActive: tripType == 1,
                                onTap: () =>
                                    ref.read(tripTypeProvider.notifier).state = 1,
                              ),
                              _TripTypeButton(
                                label: 'Multi-city',
                                isActive: tripType == 2,
                                onTap: () =>
                                    ref.read(tripTypeProvider.notifier).state = 2,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ── کارت From/To/Date/Passengers ──
                        Container(
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.darkSurface : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            ),
                          ),
                          child: Column(
                            children: [
                              _RouteRow(
                                isDark: isDark,
                                label: 'From',
                                city: 'Kabul (KBL)',
                                airport: 'Hamid Karzai International Airport',
                                trailingIcon: Icons.location_on_outlined,
                              ),
                              Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder),
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  _RouteRow(
                                    isDark: isDark,
                                    label: 'To',
                                    city: 'Dubai (DXB)',
                                    airport: 'Dubai International Airport',
                                    trailingIcon: Icons.location_on_outlined,
                                  ),
                                  // ── دکمه سوآپ شناور بین دو فیلد ──
                                  Positioned(
                                    right: 50,
                                    top: -22,
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.blue.withOpacity(0.25)
                                            : AppColors.infoBg,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isDark
                                              ? AppColors.darkSurface
                                              : Colors.white,
                                          width: 3,
                                        ),
                                      ),
                                      child: Icon(Icons.swap_vert,
                                          size: 18,
                                          color: isDark ? AppColors.sky : AppColors.blue),
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder),

                              // ── Departure / Return ──
                              Row(
                                children: [
                                  Expanded(
                                    child: _DateCell(
                                      isDark: isDark,
                                      label: 'Departure',
                                      date: '12 Jun, 2024',
                                    ),
                                  ),
                                  Container(
                                    width: 1,
                                    height: 44,
                                    color: isDark
                                        ? AppColors.darkBorder
                                        : AppColors.lightBorder,
                                  ),
                                  Expanded(
                                    child: _DateCell(
                                      isDark: isDark,
                                      label: 'Return',
                                      date: '19 Jun, 2024',
                                      hasClear: tripType == 1,
                                    ),
                                  ),
                                ],
                              ),
                              Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder),

                              // ── Passengers & Class ──
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                child: Row(
                                  children: [
                                    Icon(Icons.person_outline,
                                        size: 18,
                                        color: isDark
                                            ? Colors.white38
                                            : AppColors.lightTextHint),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Passengers & Class',
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 10,
                                                color: isDark
                                                    ? Colors.white38
                                                    : AppColors.lightTextHint,
                                              )),
                                          Text('1 Passenger, Economy',
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                                color: isDark
                                                    ? Colors.white
                                                    : AppColors.navy,
                                              )),
                                        ],
                                      ),
                                    ),
                                    Icon(Icons.keyboard_arrow_down,
                                        color: isDark
                                            ? Colors.white38
                                            : AppColors.lightTextHint),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // ── دکمه Search Flights ──
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: () => context.push(AppRoutes.flightResults),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: const Text(
                              'Search Flights',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── Recent Searches ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Recent Searches',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              ),
                            ),
                            Text(
                              'Clear All',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                color: isDark ? AppColors.sky : AppColors.blue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        SizedBox(
                          height: 60,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            children: [
                              _RecentSearchChip(
                                  isDark: isDark, route: 'KBL – DXB', dates: '12 Jun – 19 Jun'),
                              const SizedBox(width: 10),
                              _RecentSearchChip(
                                  isDark: isDark, route: 'KBL – IST', dates: '05 Jun – 12 Jun'),
                              const SizedBox(width: 10),
                              _RecentSearchChip(
                                  isDark: isDark, route: 'KBL – DOH', dates: '20 May – 27 May'),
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
        ],
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _TopTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _TopTab({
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
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 5),
              Text(label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: color,
                  )),
            ],
          ),
          const SizedBox(height: 6),
          Container(height: 2, width: 50, color: isActive ? AppColors.blue : Colors.transparent),
        ],
      ),
    );
  }
}

class _TripTypeButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TripTypeButton({required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isActive ? AppColors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : AppColors.lightTextSecond,
            ),
          ),
        ),
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final String city;
  final String airport;
  final IconData trailingIcon;

  const _RouteRow({
    required this.isDark,
    required this.label,
    required this.city,
    required this.airport,
    required this.trailingIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(
            label == 'From' ? Icons.location_on_outlined : Icons.location_on,
            size: 18,
            color: isDark ? Colors.white38 : AppColors.lightTextHint,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Text(city,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text(airport,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                    )),
              ],
            ),
          ),
          Icon(trailingIcon, size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}

class _DateCell extends StatelessWidget {
  final bool isDark;
  final String label;
  final String date;
  final bool hasClear;

  const _DateCell({
    required this.isDark,
    required this.label,
    required this.date,
    this.hasClear = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.calendar_today_outlined,
              size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Text(date,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ],
            ),
          ),
          if (hasClear)
            Icon(Icons.close,
                size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}

class _RecentSearchChip extends StatelessWidget {
  final bool isDark;
  final String route;
  final String dates;

  const _RecentSearchChip({required this.isDark, required this.route, required this.dates});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        children: [
          Icon(Icons.flight, size: 14, color: isDark ? AppColors.sky : AppColors.blue),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(route,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppColors.navy,
                  )),
              Text(dates,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9,
                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                  )),
            ],
          ),
          const SizedBox(width: 8),
          Icon(Icons.close, size: 14, color: isDark ? Colors.white24 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}
