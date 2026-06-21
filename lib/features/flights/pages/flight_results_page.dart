import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/flight_model.dart';

class FlightResultsPage extends StatelessWidget {
  const FlightResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر: برگشت + لوگو + بل + فیلتر ──
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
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
                  Icon(Icons.notifications_outlined,
                      color: isDark ? Colors.white : AppColors.navy),
                  const SizedBox(width: 14),
                  Icon(Icons.tune,
                      color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            // ── خلاصه مسیر + Change Search ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Kabul (KBL)',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : AppColors.navy,
                                )),
                            Icon(Icons.arrow_forward,
                                size: 16,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                            Text(' Dubai (DXB)',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : AppColors.navy,
                                )),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '12 Jun – 19 Jun · 1 Passenger · Economy',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5,
                            color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.edit_outlined, size: 14, color: AppColors.blue),
                    label: const Text('Change Search',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blue,
                        )),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.blue),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── تعداد نتایج + Sort ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('32 Flights Found',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Row(
                    children: [
                      Text('Sort by: ',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                          )),
                      Text('Best',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.sky : AppColors.blue,
                          )),
                      Icon(Icons.keyboard_arrow_down,
                          size: 16, color: isDark ? AppColors.sky : AppColors.blue),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ── ردیف فیلترها ──
            SizedBox(
              height: 38,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _FilterChip(label: 'Filters', icon: Icons.filter_list, isActive: true, isDark: isDark),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Price', icon: Icons.keyboard_arrow_down, isDark: isDark),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Duration', icon: Icons.keyboard_arrow_down, isDark: isDark),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Airlines', icon: Icons.keyboard_arrow_down, isDark: isDark),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'More', icon: Icons.keyboard_arrow_down, isDark: isDark),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── لیست پروازها ──
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                itemCount: mockFlights.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final flight = mockFlights[index];
                  return _FlightCard(
                    flight: flight,
                    isDark: isDark,
                    onSelect: () => context.push(
                      '${AppRoutes.flightDetails}?id=${flight.id}',
                    ),
                  );
                },
              ),
            ),

            // ── باکس Book with confidence ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.luggage_outlined, color: AppColors.blue, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Book with confidence',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          Text('Free cancellation on selected flights',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                              )),
                        ],
                      ),
                    ),
                    Text('Learn More',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _ResultsBottomNav(isDark: isDark),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final bool isDark;

  const _FilterChip({
    required this.label,
    required this.icon,
    this.isActive = false,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isActive
            ? (isDark ? AppColors.blue.withOpacity(0.18) : AppColors.infoBg)
            : (isDark ? AppColors.darkSurface : Colors.white),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isActive
              ? AppColors.blue
              : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 14,
              color: isActive
                  ? AppColors.blue
                  : (isDark ? Colors.white54 : AppColors.lightTextSecond)),
          const SizedBox(width: 4),
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? AppColors.blue
                    : (isDark ? Colors.white70 : AppColors.lightTextSecond),
              )),
        ],
      ),
    );
  }
}

class _FlightCard extends StatelessWidget {
  final FlightModel flight;
  final bool isDark;
  final VoidCallback onSelect;

  const _FlightCard({required this.flight, required this.isDark, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (flight.isBest)
            Container(
              margin: const EdgeInsets.fromLTRB(12, 10, 12, 0),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.successBg,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('Best',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.success,
                  )),
            ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── ایرلاین + قیمت + دکمه ──
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor:
                          isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                      child: Text(
                        flight.airlineCode,
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(flight.airlineName,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          Text(flight.flightNumber,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                              )),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('${flight.currency}${flight.price.toInt()}',
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: AppColors.blue,
                            )),
                        Text('Per Passenger',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9.5,
                              color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                            )),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ── زمان‌ها و مسیر ──
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(flight.departTime,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Text(flight.fromCode,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5,
                              color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                            )),
                      ],
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(flight.duration,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                              )),
                          Row(
                            children: [
                              Expanded(
                                  child: Divider(
                                      color: isDark
                                          ? AppColors.darkBorder
                                          : AppColors.lightBorder)),
                              Icon(Icons.arrow_forward,
                                  size: 14,
                                  color: isDark ? Colors.white38 : AppColors.lightTextHint),
                            ],
                          ),
                          Text(
                            flight.isDirect ? 'Direct' : '1 Stop',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
                              color: flight.isDirect ? AppColors.success : AppColors.warning,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(flight.arriveTime,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Text(flight.toCode,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5,
                              color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                            )),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // ── دکمه Select ──
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: onSelect,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text('Select',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        )),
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

class _ResultsBottomNav extends StatelessWidget {
  final bool isDark;
  const _ResultsBottomNav({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : Colors.white,
        border: Border(
            top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              _NavItem(icon: Icons.home_rounded, label: 'Home', isActive: true, isDark: isDark, onTap: () => context.go(AppRoutes.home)),
              _NavItem(icon: Icons.calendar_today_outlined, label: 'Bookings', isActive: false, isDark: isDark),
              _NavItem(icon: Icons.map_outlined, label: 'Trips', isActive: false, isDark: isDark),
              _NavItem(icon: Icons.person_outline, label: 'Profile', isActive: false, isDark: isDark),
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
    final color = isActive ? AppColors.blue : (isDark ? Colors.white38 : AppColors.lightTextHint);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 3),
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: color,
                )),
          ],
        ),
      ),
    );
  }
}
