import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/hotel_model.dart';

class HotelResultsPage extends StatelessWidget {
  const HotelResultsPage({super.key});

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
                  Icon(Icons.call_outlined, size: 20, color: isDark ? Colors.white : AppColors.navy),
                  const SizedBox(width: 14),
                  InkWell(
                    onTap: () => context.push(AppRoutes.profile),
                    child: Icon(Icons.person_outline,
                        size: 20, color: isDark ? Colors.white : AppColors.navy),
                  ),
                ],
              ),
            ),

            // ── خلاصه جستجو ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: Row(
                  children: [
                    Icon(Icons.king_bed_outlined,
                        size: 18, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Dubai, United Arab Emirates',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          Text('12 Jun – 14 Jun, 2024 (2 Nights)  •  2 Guests, 1 Room',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                              )),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Change',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                        const SizedBox(width: 2),
                        Icon(Icons.edit_outlined,
                            size: 13, color: isDark ? AppColors.sky : AppColors.blue),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── Filter / Sort / Map ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _ToolButton(
                        icon: Icons.tune, label: 'Filter', isDark: isDark),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: _ToolButton(
                        icon: null,
                        label: 'Sort by',
                        value: 'Recommended',
                        trailingIcon: Icons.keyboard_arrow_down,
                        isDark: isDark),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _ToolButton(icon: Icons.map_outlined, label: 'Map', isDark: isDark),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('312 hotels found',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Row(
                    children: [
                      Text('Prices include taxes and fees',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                          )),
                      const SizedBox(width: 4),
                      Icon(Icons.info_outline,
                          size: 12, color: isDark ? Colors.white24 : AppColors.lightTextHint),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                itemCount: mockHotels.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final hotel = mockHotels[index];
                  return _HotelCard(
                    hotel: hotel,
                    isDark: isDark,
                    onTap: () => context.push('${AppRoutes.hotelDetails}?id=${hotel.id}'),
                  );
                },
              ),
            ),

            // ── نوار پایین: USD + View on Map ──
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : Colors.white,
                border: Border(
                    top: BorderSide(
                        color: isDark ? AppColors.darkBorder : AppColors.lightBorder)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('USD',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Icon(Icons.keyboard_arrow_down,
                            size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Icon(Icons.map_outlined,
                          size: 16, color: isDark ? AppColors.sky : AppColors.blue),
                      label: Text('View on Map',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.sky : AppColors.blue,
                          )),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        side: BorderSide(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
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

class _ToolButton extends StatelessWidget {
  final IconData? icon;
  final String label;
  final String? value;
  final IconData? trailingIcon;
  final bool isDark;

  const _ToolButton({
    this.icon,
    required this.label,
    this.value,
    this.trailingIcon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null)
            Icon(icon, size: 15, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
          if (icon != null) const SizedBox(width: 5),
          if (value == null)
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white70 : AppColors.lightTextSecond,
                ))
          else
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 8.5,
                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                      )),
                  Text(value!,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                ],
              ),
            ),
          if (trailingIcon != null)
            Icon(trailingIcon,
                size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final HotelModel hotel;
  final bool isDark;
  final VoidCallback onTap;

  const _HotelCard({required this.hotel, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                  child: Image.network(
                    hotel.imageUrl,
                    width: 110,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(width: 110, height: 150, color: AppColors.lightBorder),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Icon(Icons.favorite_border, color: Colors.white, size: 18),
                ),
                Positioned(
                  bottom: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.blue,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(hotel.score.toString(),
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(hotel.name,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                        ),
                      ],
                    ),
                    Row(
                      children: List.generate(
                        hotel.rating.toInt(),
                        (_) => const Icon(Icons.star, size: 11, color: AppColors.gold),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text('${hotel.location}  •  ${hotel.distanceKm} km to center',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10,
                                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                              )),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    if (hotel.freeCancellation)
                      Row(
                        children: [
                          const Icon(Icons.check_circle, size: 11, color: AppColors.success),
                          const SizedBox(width: 3),
                          Text('Free cancellation',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 9.5,
                                color: AppColors.success,
                              )),
                        ],
                      ),
                    const SizedBox(height: 6),
                    Text(hotel.cheapestRoom.name,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white70 : AppColors.navy,
                        )),
                    Text(hotel.cheapestRoom.bedType,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.5,
                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                        )),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${hotel.cheapestRoom.currency}${hotel.cheapestRoom.price.toInt()}',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                              Text('Includes taxes and fees',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 8,
                                    color: isDark ? Colors.white24 : AppColors.lightTextHint,
                                  )),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 32,
                          child: ElevatedButton(
                            onPressed: onTap,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Text('View Deal',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                )),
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
    );
  }
}
