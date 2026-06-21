import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/booking_model.dart';

final bookingsFilterProvider = StateProvider<int>((ref) => 0); // 0=All,1=Upcoming,2=Completed,3=Cancelled

class MyBookingsPage extends ConsumerWidget {
  const MyBookingsPage({super.key});

  static const _filters = ['All', 'Upcoming', 'Completed', 'Cancelled'];

  static const _typeIcons = {
    BookingType.hotel: Icons.bed_outlined,
    BookingType.flight: Icons.flight_outlined,
    BookingType.tour: Icons.explore_outlined,
    BookingType.transfer: Icons.directions_car_outlined,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filter = ref.watch(bookingsFilterProvider);

    final filteredBookings = filter == 0
        ? mockBookings
        : mockBookings.where((b) {
            switch (filter) {
              case 1:
                return b.status == BookingStatus.upcoming;
              case 2:
                return b.status == BookingStatus.completed;
              case 3:
                return b.status == BookingStatus.cancelled;
              default:
                return true;
            }
          }).toList();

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
                          child: const Text('2',
                              style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.w700)),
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
                  Text('My Bookings',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('View and manage all your travel bookings',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── تب‌های فیلتر ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface2 : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: Row(
                  children: List.generate(_filters.length, (i) {
                    final isActive = filter == i;
                    return Expanded(
                      child: InkWell(
                        onTap: () => ref.read(bookingsFilterProvider.notifier).state = i,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.blue : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(_filters[i],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isActive
                                    ? Colors.white
                                    : (isDark ? Colors.white54 : AppColors.lightTextSecond),
                              )),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                children: [
                  ...filteredBookings.map((b) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _BookingCard(
                          booking: b,
                          isDark: isDark,
                          icon: _typeIcons[b.type]!,
                          onTap: () => context.push('${AppRoutes.bookingDetails}?id=${b.id}'),
                        ),
                      )),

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
                          child: const Icon(Icons.headset_mic_outlined, color: AppColors.blue, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Need help with your booking?',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white : AppColors.navy,
                                  )),
                              Text('Our support team is here to help you.',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10,
                                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                  )),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => context.push(AppRoutes.supportChat),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.blue),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text('Contact Support',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? AppColors.sky : AppColors.blue,
                              )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'bookings',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'bookings', 'profile'],
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final BookingModel booking;
  final bool isDark;
  final IconData icon;
  final VoidCallback onTap;

  const _BookingCard({
    required this.booking,
    required this.isDark,
    required this.icon,
    required this.onTap,
  });

  Color get _statusColor {
    switch (booking.status) {
      case BookingStatus.upcoming:
        return AppColors.success;
      case BookingStatus.completed:
        return AppColors.blue;
      case BookingStatus.cancelled:
        return AppColors.error;
    }
  }

  String get _statusLabel {
    switch (booking.status) {
      case BookingStatus.upcoming:
        return 'Upcoming';
      case BookingStatus.completed:
        return 'Completed';
      case BookingStatus.cancelled:
        return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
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
                booking.imageUrl,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(width: 72, height: 72, color: AppColors.lightBorder),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.blue.withOpacity(0.18) : AppColors.infoBg,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 10, color: isDark ? AppColors.sky : AppColors.blue),
                            const SizedBox(width: 3),
                            Text(booking.typeLabel,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? AppColors.sky : AppColors.blue,
                                )),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: _statusColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(_statusLabel,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              color: _statusColor,
                            )),
                      ),
                      const SizedBox(width: 4),
                      Icon(Icons.chevron_right,
                          size: 16, color: isDark ? Colors.white24 : AppColors.lightTextHint),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(booking.title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text(booking.subtitle,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 10,
                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                      )),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: 10, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(booking.dateInfo,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9.5,
                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                            )),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Icon(Icons.person_outline,
                                size: 10, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                            const SizedBox(width: 3),
                            Expanded(
                              child: Text(booking.extraInfo,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9.5,
                                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                  )),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Total',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 8.5,
                                color: isDark ? Colors.white38 : AppColors.lightTextHint,
                              )),
                          Text('\$${booking.total.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.blue,
                              )),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
