import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/hotel_model.dart';

class RoomSelectionPage extends StatelessWidget {
  final String hotelId;
  const RoomSelectionPage({super.key, required this.hotelId});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hotel = mockHotels.firstWhere((h) => h.id == hotelId, orElse: () => mockHotel);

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
                  const SizedBox(width: 14),
                  Icon(Icons.favorite_border, size: 19, color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت خلاصه هتل ──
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
                          Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  hotel.imageUrl,
                                  width: 72,
                                  height: 72,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      Container(width: 72, height: 72, color: AppColors.lightBorder),
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: Icon(Icons.favorite_border, size: 14, color: Colors.white),
                              ),
                            ],
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(hotel.name,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Row(
                                  children: List.generate(
                                    hotel.rating.toInt(),
                                    (_) => const Icon(Icons.star, size: 11, color: AppColors.gold),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(Icons.location_on_outlined,
                                        size: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 2),
                                    Expanded(
                                      child: Text('${hotel.location}  •  ${hotel.distanceKm} km to center',
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.5,
                                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                          )),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_outlined,
                                        size: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 4),
                                    Text('12 Jun – 14 Jun, 2024  •  2 Nights',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(Icons.people_outline,
                                            size: 11,
                                            color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                        const SizedBox(width: 4),
                                        Text('2 Guests, 1 Room',
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 9.5,
                                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                            )),
                                      ],
                                    ),
                                    Text('Change',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? AppColors.sky : AppColors.blue,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Choose your room',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Select the room that best suits your stay',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 12),

                    ...hotel.rooms.map((room) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _RoomCard(
                            room: room,
                            isDark: isDark,
                            onSelect: () => context.push(
                              '${AppRoutes.hotelCheckout}?hotelId=${hotel.id}&roomId=${room.id}',
                            ),
                          ),
                        )),

                    const SizedBox(height: 6),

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

class _RoomCard extends StatelessWidget {
  final RoomModel room;
  final bool isDark;
  final VoidCallback onSelect;

  const _RoomCard({required this.room, required this.isDark, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=300',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(width: 100, height: 100, color: AppColors.lightBorder),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(room.name,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Icon(Icons.bed_outlined, size: 13, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                    const SizedBox(width: 4),
                    Text('${room.bedType}  •  ${room.view}  •  ${room.sizeSqm} m²',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                        )),
                  ],
                ),
                const SizedBox(height: 5),
                if (room.freeBreakfast) _RoomTag(text: 'Free breakfast', isDark: isDark),
                if (room.freeCancellation) _RoomTag(text: 'Free cancellation', isDark: isDark),
                const SizedBox(height: 3),
                InkWell(
                  onTap: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Room Details',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.sky : AppColors.blue,
                          )),
                      Icon(Icons.keyboard_arrow_down,
                          size: 15, color: isDark ? AppColors.sky : AppColors.blue),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('2 nights, 1 room',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 9,
                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                  )),
              Text('${room.currency}${room.price.toInt()}',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue,
                  )),
              Text('Includes taxes and fees',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 8,
                    color: isDark ? Colors.white24 : AppColors.lightTextHint,
                  )),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: onSelect,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Select',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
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

class _RoomTag extends StatelessWidget {
  final String text;
  final bool isDark;

  const _RoomTag({required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 12, color: AppColors.success),
          const SizedBox(width: 4),
          Text(text,
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 10.5, color: AppColors.success)),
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
