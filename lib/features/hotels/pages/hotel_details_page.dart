import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/hotel_model.dart';

class HotelDetailsPage extends StatefulWidget {
  final String hotelId;
  const HotelDetailsPage({super.key, required this.hotelId});

  @override
  State<HotelDetailsPage> createState() => _HotelDetailsPageState();
}

class _HotelDetailsPageState extends State<HotelDetailsPage> {
  bool _isFavorite = false;
  bool _aboutExpanded = false;

  static const _amenityIcons = {
    'Free WiFi': Icons.wifi,
    'Pool': Icons.pool,
    'Spa': Icons.spa_outlined,
    'Fitness Center': Icons.fitness_center,
    'Restaurant': Icons.restaurant_outlined,
    'Parking': Icons.local_parking_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hotel = mockHotels.firstWhere(
      (h) => h.id == widget.hotelId,
      orElse: () => mockHotel,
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
                  InkWell(
                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                    child: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: _isFavorite ? AppColors.error : (isDark ? Colors.white : AppColors.navy),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Icon(Icons.ios_share_outlined, size: 19, color: isDark ? Colors.white : AppColors.navy),
                  const SizedBox(width: 14),
                  Icon(Icons.call_outlined, size: 19, color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(0, 0, 0, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── تصویر اصلی ──
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Image.network(
                              hotel.imageUrl,
                              height: 200,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(height: 200, color: AppColors.lightBorder),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 28,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text('1 / 24',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.5,
                                  color: Colors.white,
                                )),
                          ),
                        ),
                        Positioned(
                          right: 28,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.photo_library_outlined, size: 13, color: AppColors.navy),
                                SizedBox(width: 4),
                                Text('View Photos',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.navy,
                                    )),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ── نام و امتیاز ──
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(hotel.name,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 19,
                                          fontWeight: FontWeight.w700,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    Row(
                                      children: List.generate(
                                        hotel.rating.toInt(),
                                        (_) => const Icon(Icons.star, size: 14, color: AppColors.gold),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on_outlined,
                                            size: 13,
                                            color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                                        const SizedBox(width: 3),
                                        Text('${hotel.location}  •  ${hotel.distanceKm} km to center',
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: AppColors.blue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(hotel.score.toString(),
                                        style: const TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        )),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(hotel.scoreLabel,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text('${hotel.reviewCount} reviews',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9,
                                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                      )),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          if (hotel.freeCancellation)
                            Row(
                              children: [
                                const Icon(Icons.check_circle, size: 13, color: AppColors.success),
                                const SizedBox(width: 4),
                                Text('Free cancellation',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      color: AppColors.success,
                                    )),
                              ],
                            ),

                          const SizedBox(height: 16),

                          // ── Top Amenities ──
                          Container(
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
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Top Amenities',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    Icon(Icons.chevron_right,
                                        size: 18,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: hotel.amenities.take(6).map((a) {
                                    return Column(
                                      children: [
                                        Icon(_amenityIcons[a] ?? Icons.check,
                                            size: 19, color: isDark ? AppColors.sky : AppColors.blue),
                                        const SizedBox(height: 4),
                                        Text(a,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 8.5,
                                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                            )),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text('About this property',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 6),
                          Text(
                            hotel.aboutText,
                            maxLines: _aboutExpanded ? null : 3,
                            overflow: _aboutExpanded ? null : TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              height: 1.5,
                              color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                            ),
                          ),
                          InkWell(
                            onTap: () => setState(() => _aboutExpanded = !_aboutExpanded),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(_aboutExpanded ? 'Show less' : 'Read more',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? AppColors.sky : AppColors.blue,
                                    )),
                                Icon(
                                  _aboutExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  size: 16,
                                  color: isDark ? AppColors.sky : AppColors.blue,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text('Choose your room',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 10),

                          // ── کارت اتاق پیش‌فرض (اولین اتاق) ──
                          _RoomPreviewCard(
                            room: hotel.rooms.first,
                            isDark: isDark,
                            onSeeAvailability: () =>
                                context.push('${AppRoutes.roomSelection}?hotelId=${hotel.id}'),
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
                      Text('${hotel.cheapestRoom.currency}${hotel.cheapestRoom.price.toInt()}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text('Includes taxes and fees',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            color: isDark ? Colors.white38 : AppColors.lightTextHint,
                          )),
                    ],
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () =>
                            context.push('${AppRoutes.roomSelection}?hotelId=${hotel.id}'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Select Room',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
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

class _RoomPreviewCard extends StatelessWidget {
  final RoomModel room;
  final bool isDark;
  final VoidCallback onSeeAvailability;

  const _RoomPreviewCard({required this.room, required this.isDark, required this.onSeeAvailability});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=300',
              width: 90,
              height: 90,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) =>
                  Container(width: 90, height: 90, color: AppColors.lightBorder),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(room.name,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text('${room.bedType}  •  ${room.view}  •  ${room.sizeSqm} m²',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                    )),
                const SizedBox(height: 4),
                if (room.freeBreakfast)
                  _RoomTag(text: 'Free breakfast', isDark: isDark),
                if (room.freeCancellation)
                  _RoomTag(text: 'Free cancellation', isDark: isDark),
                if (room.payAtProperty)
                  _RoomTag(text: 'Pay at the property', isDark: isDark, isNeutral: true),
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
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.blue,
                  )),
              Text('Includes taxes and fees',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 8,
                    color: isDark ? Colors.white24 : AppColors.lightTextHint,
                  )),
              const SizedBox(height: 6),
              ElevatedButton(
                onPressed: onSeeAvailability,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('See Availability',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10.5,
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
  final bool isNeutral;

  const _RoomTag({required this.text, required this.isDark, this.isNeutral = false});

  @override
  Widget build(BuildContext context) {
    final color = isNeutral
        ? (isDark ? Colors.white38 : AppColors.lightTextSecond)
        : AppColors.success;
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(isNeutral ? Icons.info_outline : Icons.check_circle, size: 11, color: color),
          const SizedBox(width: 3),
          Text(text,
              style: TextStyle(fontFamily: 'Poppins', fontSize: 9.5, color: color)),
        ],
      ),
    );
  }
}
