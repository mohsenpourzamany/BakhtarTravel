import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../models/transfer_model.dart';

class TransferBookingPage extends StatelessWidget {
  const TransferBookingPage({super.key});

  static const _transferLabels = ['Route & Vehicle', 'Details', 'Passenger Info', 'Payment', 'Confirmation'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final vehicle = mockVehicles.first; // Economy — انتخاب پیش‌فرض طبق طراحی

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
                  Icon(Icons.call_outlined, size: 19, color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Transfer Booking',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Book your airport transfer in just a few steps',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    BookingStepper(currentStep: 1, isDark: isDark, labels: _transferLabels),

                    const SizedBox(height: 16),

                    // ── From/To/Date/Time ──
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Column(
                                children: [
                                  _LocationRow(
                                    isDark: isDark,
                                    label: 'From',
                                    value: 'Dubai International Airport (DXB)',
                                    icon: Icons.flight_takeoff,
                                  ),
                                  Divider(
                                      height: 1,
                                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                  _LocationRow(
                                    isDark: isDark,
                                    label: 'To',
                                    value: 'Downtown Dubai, UAE',
                                    icon: Icons.location_on_outlined,
                                  ),
                                ],
                              ),
                              Positioned(
                                right: 14,
                                top: 38,
                                child: Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                                    borderRadius: BorderRadius.circular(9),
                                    border: Border.all(
                                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                  ),
                                  child: Icon(Icons.swap_vert,
                                      size: 15, color: isDark ? AppColors.sky : AppColors.blue),
                                ),
                              ),
                            ],
                          ),
                          Divider(
                              height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          Row(
                            children: [
                              Expanded(
                                child: _DateTimeCell(
                                    isDark: isDark,
                                    icon: Icons.calendar_today_outlined,
                                    label: 'Date',
                                    value: '22 May 2025'),
                              ),
                              Container(
                                  width: 1,
                                  height: 44,
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                              Expanded(
                                child: _DateTimeCell(
                                    isDark: isDark,
                                    icon: Icons.access_time,
                                    label: 'Time',
                                    value: '10:30 AM',
                                    hasDropdown: true),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text('Selected Vehicle',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              vehicle.imageUrl,
                              width: 84,
                              height: 64,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 84, height: 64, color: AppColors.lightBorder),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(vehicle.name,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    OutlinedButton(
                                      onPressed: () => context.pop(),
                                      style: OutlinedButton.styleFrom(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 4),
                                        side: BorderSide(
                                            color: isDark
                                                ? AppColors.darkBorder
                                                : AppColors.lightBorder),
                                        shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(7)),
                                      ),
                                      child: Text('Change',
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: isDark ? Colors.white70 : AppColors.navy,
                                          )),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.people_outline,
                                        size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 2),
                                    Text('${vehicle.maxPassengers}',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                    const SizedBox(width: 6),
                                    Icon(Icons.work_outline,
                                        size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 2),
                                    Text('${vehicle.maxBags}',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                                Text(vehicle.description,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 9.5,
                                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                    )),
                                const SizedBox(height: 4),
                                Text('\$${vehicle.price.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.blue,
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 0.85,
                      children: [
                        _PerkIcon(icon: Icons.shield_outlined, title: 'Free cancellation', sub: 'Up to 24 hours', isDark: isDark),
                        _PerkIcon(icon: Icons.gps_fixed, title: 'Flight tracking', sub: 'We monitor your flight', isDark: isDark),
                        _PerkIcon(icon: Icons.handshake_outlined, title: 'Meet & greet', sub: 'Professional driver', isDark: isDark),
                        _PerkIcon(icon: Icons.support_agent_outlined, title: '24/7 Support', sub: "We're here to help", isDark: isDark),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text('Booking Summary',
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
                          _SummaryRow(label: 'Route', value: 'DXB  →  Downtown Dubai, UAE', isDark: isDark),
                          const SizedBox(height: 8),
                          _SummaryRow(label: 'Date & Time', value: '22 May 2025, 10:30 AM', isDark: isDark),
                          const SizedBox(height: 8),
                          _SummaryRow(label: 'Vehicle', value: vehicle.name, isDark: isDark),
                          const SizedBox(height: 8),
                          _SummaryRow(label: 'Passengers', value: '2 Adults', isDark: isDark),
                          const SizedBox(height: 10),
                          Divider(
                              height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Total Price',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text('All taxes included',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9.5,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                      )),
                                ],
                              ),
                              Text('\$${vehicle.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── نوار پایین ──
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : Colors.white,
                border: Border(
                    top: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Total Price',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                          )),
                      Text('\$${vehicle.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text('All taxes included',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 8.5,
                            color: isDark ? Colors.white24 : AppColors.lightTextHint,
                          )),
                    ],
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // مرحله بعد فرم Details است — وقتی طراحیش رسید وصل می‌کنیم
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Continue to Details',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            )),
                      ),
                    ),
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

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _LocationRow extends StatelessWidget {
  final bool isDark;
  final String label;
  final String value;
  final IconData icon;

  const _LocationRow({required this.isDark, required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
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
                Text(value,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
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

class _DateTimeCell extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String label;
  final String value;
  final bool hasDropdown;

  const _DateTimeCell({
    required this.isDark,
    required this.icon,
    required this.label,
    required this.value,
    this.hasDropdown = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(icon, size: 15, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 8),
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
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ],
            ),
          ),
          if (hasDropdown)
            Icon(Icons.keyboard_arrow_down,
                size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}

class _PerkIcon extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final bool isDark;

  const _PerkIcon({required this.icon, required this.title, required this.sub, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 17, color: isDark ? AppColors.sky : AppColors.blue),
          const SizedBox(height: 4),
          Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 8.5,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.navy,
              )),
          Text(sub,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 7.5,
                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
              )),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _SummaryRow({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
            )),
        Text(value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppColors.navy,
            )),
      ],
    );
  }
}
