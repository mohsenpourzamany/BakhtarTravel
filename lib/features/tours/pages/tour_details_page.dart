import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/tour_model.dart';

class TourDetailsPage extends StatefulWidget {
  final String tourId;
  const TourDetailsPage({super.key, required this.tourId});

  @override
  State<TourDetailsPage> createState() => _TourDetailsPageState();
}

class _TourDetailsPageState extends State<TourDetailsPage> {
  bool _isFavorite = false;
  bool _aboutExpanded = false;

  static const _featureIcons = {
    'Hotel': Icons.hotel_outlined,
    'Meals': Icons.restaurant_outlined,
    'Transport': Icons.directions_bus_outlined,
    'Guide': Icons.person_outline,
    'Free Wi-Fi': Icons.wifi,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tour = mockTours.firstWhere((t) => t.id == widget.tourId, orElse: () => mockTour);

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
                        Image.network(
                          tour.imageUrl,
                          height: 230,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              Container(height: 230, color: AppColors.lightBorder),
                        ),
                        Positioned(
                          left: 16,
                          bottom: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text('1 / 18',
                                style: TextStyle(
                                    fontFamily: 'Poppins', fontSize: 10.5, color: Colors.white)),
                          ),
                        ),
                        Positioned(
                          right: 16,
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
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.successBg,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(tour.badge,
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.success,
                                )),
                          ),
                          const SizedBox(height: 6),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(tour.title,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on_outlined,
                                            size: 13,
                                            color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                                        const SizedBox(width: 3),
                                        Expanded(
                                          child: Text(tour.cities.join(', '),
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 11.5,
                                                color: isDark
                                                    ? Colors.white54
                                                    : AppColors.lightTextSecond,
                                              )),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Icon(Icons.calendar_today_outlined,
                                            size: 12,
                                            color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                        const SizedBox(width: 3),
                                        Text('${tour.days} Days / ${tour.nights} Nights',
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              color: isDark
                                                  ? Colors.white54
                                                  : AppColors.lightTextSecond,
                                            )),
                                        const SizedBox(width: 8),
                                        Icon(Icons.groups_outlined,
                                            size: 12,
                                            color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                        const SizedBox(width: 3),
                                        Text(tour.tourType,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              color: isDark
                                                  ? Colors.white54
                                                  : AppColors.lightTextSecond,
                                            )),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        const Icon(Icons.star, size: 13, color: AppColors.gold),
                                        const SizedBox(width: 3),
                                        Text('${tour.rating}  (${tour.reviewCount} reviews)',
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: isDark ? Colors.white70 : AppColors.navy,
                                            )),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('From',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10,
                                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                      )),
                                  Text('\$${tour.pricePerPerson.toInt()}',
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 19,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.blue,
                                      )),
                                  Text('Per Person',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 9,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                      )),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          // ── Feature icons row ──
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.darkSurface : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _FeatureIcon(
                                    icon: Icons.hotel_outlined,
                                    label: 'Hotel',
                                    value: tour.hotelStars,
                                    isDark: isDark),
                                _FeatureIcon(
                                    icon: Icons.restaurant_outlined,
                                    label: 'Meals',
                                    value: 'Breakfast',
                                    isDark: isDark),
                                _FeatureIcon(
                                    icon: Icons.directions_bus_outlined,
                                    label: 'Transport',
                                    value: tour.transport,
                                    isDark: isDark),
                                _FeatureIcon(
                                    icon: Icons.person_outline,
                                    label: 'Guide',
                                    value: tour.guideLanguage,
                                    isDark: isDark),
                                _FeatureIcon(
                                    icon: Icons.wifi,
                                    label: 'Free',
                                    value: 'Wi-Fi',
                                    isDark: isDark),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text('About this tour',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 6),
                          Text(
                            tour.aboutText,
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
                                  _aboutExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                                  size: 16,
                                  color: isDark ? AppColors.sky : AppColors.blue,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                          Text('Highlights',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 8),
                          ...tour.highlights.map((h) => Padding(
                                padding: const EdgeInsets.only(bottom: 7),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.check_circle, size: 16, color: AppColors.success),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(h,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 12,
                                            color: isDark ? Colors.white70 : AppColors.navy,
                                          )),
                                    ),
                                  ],
                                ),
                              )),

                          const SizedBox(height: 16),

                          Text('Itinerary',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 10),

                          ...tour.itinerary.asMap().entries.map((entry) {
                            final isLast = entry.key == tour.itinerary.length - 1;
                            final day = entry.value;
                            return _ItineraryItem(day: day, isLast: isLast, isDark: isDark);
                          }),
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('From',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10,
                                color: isDark ? Colors.white38 : AppColors.lightTextHint,
                              )),
                          Text('\$${tour.pricePerPerson.toInt()}',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          Text('Per Person',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 9,
                                color: isDark ? Colors.white38 : AppColors.lightTextHint,
                              )),
                        ],
                      ),
                      const Spacer(),
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () =>
                                context.push('${AppRoutes.tourBooking}?id=${tour.id}'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('Check Availability',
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
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _BottomPerk(
                          icon: Icons.shield_outlined,
                          title: 'Best Price Guarantee',
                          sub: 'Find a lower price? We\'ll match it',
                          isDark: isDark),
                      _BottomPerk(
                          icon: Icons.event_busy_outlined,
                          title: 'Free Cancellation',
                          sub: 'Up to 48 hours before tour',
                          isDark: isDark),
                      _BottomPerk(
                          icon: Icons.headset_mic_outlined,
                          title: '24/7 Support',
                          sub: "We're here to help",
                          isDark: isDark),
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

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _FeatureIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const _FeatureIcon({required this.icon, required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 19, color: isDark ? AppColors.sky : AppColors.blue),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 9.5,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : AppColors.navy,
            )),
        Text(value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 8,
              color: isDark ? Colors.white38 : AppColors.lightTextSecond,
            )),
      ],
    );
  }
}

class _ItineraryItem extends StatelessWidget {
  final TourItineraryDay day;
  final bool isLast;
  final bool isDark;

  const _ItineraryItem({required this.day, required this.isLast, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                child: const Icon(Icons.location_city, size: 14, color: Colors.white),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 1.5,
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: InkWell(
                onTap: () {},
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Day ${day.day}',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 10.5,
                                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                              )),
                          Text(day.title,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 2),
                          Text(day.description,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11,
                                height: 1.4,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                              )),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right,
                        size: 18, color: isDark ? Colors.white24 : AppColors.lightTextHint),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomPerk extends StatelessWidget {
  final IconData icon;
  final String title;
  final String sub;
  final bool isDark;

  const _BottomPerk({required this.icon, required this.title, required this.sub, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 14, color: AppColors.blue),
          const SizedBox(height: 2),
          Text(title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 8.5,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white70 : AppColors.navy,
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
