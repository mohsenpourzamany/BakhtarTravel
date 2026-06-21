import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/booking_model.dart';

/// نکته: طراحی فرستاده‌شده فقط برای رزرو نوع Flight بود.
/// این صفحه فعلاً برای نوع Flight کامل پیاده شده؛ وقتی طراحی
/// نسخه Hotel/Tour/Transfer این صفحه رو فرستادی، شرط نوع رو اضافه می‌کنیم.
class BookingDetailsPage extends StatelessWidget {
  final String bookingId;
  const BookingDetailsPage({super.key, required this.bookingId});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final booking = mockBookings.firstWhere(
      (b) => b.id == bookingId,
      orElse: () => mockBookings.firstWhere((b) => b.type == BookingType.flight),
    );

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
                  Icon(Icons.ios_share_outlined, size: 19, color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Booking Details',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Text('Booking Reference: ${booking.bookingRef ?? booking.id}',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11,
                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                            )),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.successBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text('Upcoming',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.success,
                        )),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت خلاصه پرواز ──
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              booking.imageUrl,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 80, height: 80, color: AppColors.lightBorder),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: isDark ? AppColors.blue.withOpacity(0.18) : AppColors.infoBg,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(booking.typeLabel,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9,
                                        fontWeight: FontWeight.w600,
                                        color: isDark ? AppColors.sky : AppColors.blue,
                                      )),
                                ),
                                Text(booking.title,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(booking.subtitle,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                    )),
                                const SizedBox(height: 4),
                                Text(booking.dateInfo,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                                Row(
                                  children: [
                                    Icon(Icons.people_outline,
                                        size: 12, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 3),
                                    Text(booking.extraInfo,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text('Journey Details',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  children: [
                                    Container(
                                      width: 9,
                                      height: 9,
                                      decoration: const BoxDecoration(
                                          color: AppColors.blue, shape: BoxShape.circle),
                                    ),
                                    Expanded(
                                      child: Container(
                                        width: 1.5,
                                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                                      ),
                                    ),
                                    Container(
                                      width: 9,
                                      height: 9,
                                      decoration: const BoxDecoration(
                                          color: AppColors.blue, shape: BoxShape.circle),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text('08:45 AM',
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: isDark ? Colors.white : AppColors.navy,
                                                  )),
                                              Text('15 Jun 2025',
                                                  style: TextStyle(
                                                    fontFamily: 'Poppins',
                                                    fontSize: 9.5,
                                                    color: isDark
                                                        ? Colors.white38
                                                        : AppColors.lightTextSecond,
                                                  )),
                                            ],
                                          ),
                                          const SizedBox(width: 10),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 7, vertical: 3),
                                            decoration: BoxDecoration(
                                              color: isDark
                                                  ? AppColors.darkSurface2
                                                  : AppColors.lightInputFill,
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: Text('4h 35m',
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 9.5,
                                                  color: isDark
                                                      ? Colors.white70
                                                      : AppColors.lightTextSecond,
                                                )),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text('DXB  ',
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                                color: isDark ? Colors.white : AppColors.navy,
                                              )),
                                          Expanded(
                                            child: Text('Dubai International Airport (DXB)',
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 11,
                                                  color: isDark
                                                      ? Colors.white70
                                                      : AppColors.navy,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Text('Dubai, UAE  •  Terminal 3',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.5,
                                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                          )),
                                      const SizedBox(height: 20),
                                      Text('12:20 PM',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: isDark ? Colors.white : AppColors.navy,
                                          )),
                                      Text('15 Jun 2025',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.5,
                                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                          )),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Text('IST  ',
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                                color: isDark ? Colors.white : AppColors.navy,
                                              )),
                                          Expanded(
                                            child: Text('Istanbul Airport (IST)',
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 11,
                                                  color: isDark ? Colors.white70 : AppColors.navy,
                                                )),
                                          ),
                                        ],
                                      ),
                                      Text('Istanbul, Turkey  •  Terminal 1',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.5,
                                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                          )),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 14),

                          Row(
                            children: [
                              Expanded(
                                child: _MiniInfoBox(
                                    label: 'Airline', value: 'Turkish Airlines\nTK 761', isDark: isDark),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _MiniInfoBox(
                                    label: 'Booking Class', value: 'Economy\nE', isDark: isDark),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text('Passenger Details',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: const [
                          _PassengerRow(name: 'Ali Ahmad', detail: 'Adult  •  Passport: A12345678'),
                          SizedBox(height: 12),
                          _PassengerRow(name: 'Sara Mohammadi', detail: 'Adult  •  Passport: B87654321'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Price Summary',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                const SizedBox(height: 10),
                                _PriceLine(label: 'Base Fare', value: '\$400.00', isDark: isDark),
                                const SizedBox(height: 6),
                                _PriceLine(label: 'Taxes & Fees', value: '\$50.00', isDark: isDark),
                                const SizedBox(height: 8),
                                Divider(
                                    height: 1,
                                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                const SizedBox(height: 8),
                                Text('Total Amount',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                    )),
                                const Text('\$450.00',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.blue,
                                    )),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Payment Information',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                const SizedBox(height: 10),
                                _InfoLine(label: 'Payment Method', value: 'Credit Card', isDark: isDark),
                                const SizedBox(height: 6),
                                _InfoLine(label: 'Paid On', value: '10 May 2025', isDark: isDark),
                                const SizedBox(height: 8),
                                Text('Payment Status',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 9.5,
                                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                    )),
                                const SizedBox(height: 3),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.successBg,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text('Paid',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.success,
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.delete_outline, size: 16, color: AppColors.error),
                            label: const Text('Cancel Booking',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.error,
                                )),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              side: BorderSide(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.edit_outlined, size: 16, color: Colors.white),
                            label: const Text('Manage Booking',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                )),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            ),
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
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'bookings',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'bookings', 'profile'],
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _MiniInfoBox extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _MiniInfoBox({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final lines = value.split('\n');
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 9.5,
                color: isDark ? Colors.white38 : AppColors.lightTextHint,
              )),
          Text(lines[0],
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.navy,
              )),
          if (lines.length > 1)
            Text(lines[1],
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                )),
        ],
      ),
    );
  }
}

class _PassengerRow extends StatelessWidget {
  final String name;
  final String detail;

  const _PassengerRow({required this.name, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      final isDark = Theme.of(context).brightness == Brightness.dark;
      return Row(
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.blue.withOpacity(0.15),
            child: const Icon(Icons.person, size: 16, color: AppColors.blue),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppColors.navy,
                  )),
              Text(detail,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                  )),
            ],
          ),
        ],
      );
    });
  }
}

class _PriceLine extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _PriceLine({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
            )),
        Text(value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppColors.navy,
            )),
      ],
    );
  }
}

class _InfoLine extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _InfoLine({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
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
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppColors.navy,
            )),
      ],
    );
  }
}
