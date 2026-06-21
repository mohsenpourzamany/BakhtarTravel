import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/transfer_model.dart';

final transferTypeProvider = StateProvider<int>((ref) => 0); // 0=One Way, 1=Round Trip, 2=Hourly
final selectedVehicleProvider = StateProvider<String>((ref) => 'economy');

class AirportTransferPage extends ConsumerWidget {
  const AirportTransferPage({super.key});

  static const _types = ['One Way', 'Round Trip', 'Hourly Booking'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tripType = ref.watch(transferTypeProvider);
    final selectedVehicleId = ref.watch(selectedVehicleProvider);
    final selectedVehicle =
        mockVehicles.firstWhere((v) => v.id == selectedVehicleId, orElse: () => mockVehicles.first);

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
                    Text('Airport Transfer',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Reliable and comfortable transfers, on time every time',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    // ── سوییچر نوع سفر ──
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface2 : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        children: List.generate(_types.length, (i) {
                          final isActive = tripType == i;
                          return Expanded(
                            child: InkWell(
                              onTap: () => ref.read(transferTypeProvider.notifier).state = i,
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  color: isActive ? AppColors.blue : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(_types[i],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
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

                    const SizedBox(height: 14),

                    // ── کارت From/To/Date/Time ──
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
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                  ),
                                  child: Icon(Icons.swap_vert,
                                      size: 17, color: isDark ? AppColors.sky : AppColors.blue),
                                ),
                              ),
                            ],
                          ),
                          Divider(
                              height: 1,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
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

                    const SizedBox(height: 18),

                    Text('Select Vehicle',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 10),

                    Row(
                      children: mockVehicles.map((v) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                                right: v.id != mockVehicles.last.id ? 8 : 0),
                            child: _VehicleCard(
                              vehicle: v,
                              isSelected: selectedVehicleId == v.id,
                              isDark: isDark,
                              onTap: () => ref.read(selectedVehicleProvider.notifier).state = v.id,
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 14),

                    // ── ۴ مزیت ──
                    GridView.count(
                      crossAxisCount: 4,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 0.85,
                      children: [
                        _PerkIcon(icon: Icons.gps_fixed, title: 'Flight Tracking', sub: 'We monitor your flight', isDark: isDark),
                        _PerkIcon(icon: Icons.handshake_outlined, title: 'Meet & Greet', sub: 'Professional driver', isDark: isDark),
                        _PerkIcon(icon: Icons.access_time, title: 'Free Waiting', sub: '60 minutes', isDark: isDark),
                        _PerkIcon(icon: Icons.support_agent_outlined, title: '24/7 Support', sub: "We're here to help", isDark: isDark),
                      ],
                    ),

                    const SizedBox(height: 14),

                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_outlined, color: AppColors.blue, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Free cancellation',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('Cancel up to 24 hours before your pickup time.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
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
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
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
                      Text('\$${selectedVehicle.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text('View Details ›',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.sky : AppColors.blue,
                          )),
                    ],
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => context.push(AppRoutes.transferBooking),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Continue to Booking',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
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
      bottomNavigationBar: MainBottomNav(
        activeTab: 'transfer',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'profile'],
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

class _VehicleCard extends StatelessWidget {
  final VehicleModel vehicle;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _VehicleCard({
    required this.vehicle,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? AppColors.blue
                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: isSelected ? 1.8 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                  child: Image.network(
                    vehicle.imageUrl,
                    height: 64,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(height: 64, color: AppColors.lightBorder),
                  ),
                ),
                if (isSelected)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                      child: const Icon(Icons.check, size: 12, color: Colors.white),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(vehicle.name,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  const SizedBox(height: 2),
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
                  const SizedBox(height: 4),
                  Text('\$${vehicle.price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.blue,
                      )),
                ],
              ),
            ),
          ],
        ),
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
