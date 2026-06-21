import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/tour_model.dart';

final toursDestFilterProvider = StateProvider<int>((ref) => 0); // 0=All

class ToursListPage extends ConsumerWidget {
  const ToursListPage({super.key});

  static const _destinations = ['All', 'Dubai', 'Turkey', 'Thailand', 'Maldives', 'Europe'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final destFilter = ref.watch(toursDestFilterProvider);

    // اولین تور (Featured Tour) جدا نشون داده می‌شه، بقیه در Popular Tours
    final featured = mockTours.first;
    final popularTours = mockTours.skip(1).toList();

    final filtered = destFilter == 0
        ? popularTours
        : popularTours
            .where((t) => t.country.toLowerCase().contains(_destinations[destFilter].toLowerCase()) ||
                t.cities.any((c) => c.toLowerCase().contains(_destinations[destFilter].toLowerCase())))
            .toList();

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
                  _IconBtn(icon: Icons.search, isDark: isDark, onTap: () {}),
                  const SizedBox(width: 8),
                  _IconBtn(icon: Icons.tune, isDark: isDark, onTap: () {}),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tours',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Explore amazing destinations around the world',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                  Text('${mockTours.length * 24} Tours Available',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? AppColors.sky : AppColors.blue,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── جستجو ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12.5,
                          color: isDark ? Colors.white : AppColors.navy,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search destination, country, tour...',
                          hintStyle: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12.5,
                            color: isDark ? Colors.white38 : AppColors.lightTextHint,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ── فیلتر مقصد ──
            SizedBox(
              height: 34,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _destinations.length + 1, // +1 برای دکمه ...
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  if (i == _destinations.length) {
                    return InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 36,
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkSurface : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                        ),
                        child: Icon(Icons.more_horiz,
                            size: 18, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                      ),
                    );
                  }
                  final isActive = destFilter == i;
                  return InkWell(
                    onTap: () => ref.read(toursDestFilterProvider.notifier).state = i,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.blue
                            : (isDark ? AppColors.darkSurface : Colors.white),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isActive
                              ? AppColors.blue
                              : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                        ),
                      ),
                      child: Text(_destinations[i],
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isActive
                                ? Colors.white
                                : (isDark ? Colors.white70 : AppColors.lightTextSecond),
                          )),
                    ),
                  );
                },
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت Featured Tour ──
                    _FeaturedTourCard(
                      tour: featured,
                      isDark: isDark,
                      onViewDetails: () => context.push('${AppRoutes.tourDetails}?id=${featured.id}'),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Popular Tours',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Text('View All',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ],
                    ),

                    const SizedBox(height: 10),

                    ...filtered.map((tour) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _TourListCard(
                            tour: tour,
                            isDark: isDark,
                            onTap: () => context.push('${AppRoutes.tourDetails}?id=${tour.id}'),
                          ),
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'tours',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'profile'],
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  const _IconBtn({required this.icon, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Icon(icon, size: 17, color: isDark ? Colors.white70 : AppColors.navy),
      ),
    );
  }
}

class _FeaturedTourCard extends StatelessWidget {
  final TourModel tour;
  final bool isDark;
  final VoidCallback onViewDetails;

  const _FeaturedTourCard({required this.tour, required this.isDark, required this.onViewDetails});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Image.network(
            tour.imageUrl,
            height: 210,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(height: 210, color: AppColors.lightBorder),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.05), Colors.black.withOpacity(0.65)],
                  stops: const [0.3, 1],
                ),
              ),
            ),
          ),
          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(7)),
              child: Text(tour.badge,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  )),
            ),
          ),
          Positioned(
            left: 14,
            right: 14,
            bottom: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tour.title,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.2,
                    )),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 12, color: Colors.white70),
                    const SizedBox(width: 4),
                    Text('${tour.days} Days / ${tour.nights} Nights',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          color: Colors.white70,
                        )),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 12, color: AppColors.gold),
                    const SizedBox(width: 4),
                    Text('${tour.rating} Rating (${tour.reviewCount} Reviews)',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          color: Colors.white70,
                        )),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('From',
                              style: TextStyle(fontFamily: 'Poppins', fontSize: 10, color: Colors.white60)),
                          Text('\$${tour.pricePerPerson.toInt()}',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: AppColors.gold,
                              )),
                        ],
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: onViewDetails,
                      icon: const Icon(Icons.arrow_forward, size: 14, color: AppColors.navy),
                      label: const Text('View Details',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.navy,
                          )),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TourListCard extends StatelessWidget {
  final TourModel tour;
  final bool isDark;
  final VoidCallback onTap;

  const _TourListCard({required this.tour, required this.isDark, required this.onTap});

  Color get _badgeColor {
    switch (tour.badge) {
      case 'Best Seller':
        return AppColors.blue;
      case 'Popular':
        return AppColors.success;
      case 'Best Value':
        return AppColors.goldDark;
      default:
        return AppColors.gold;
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
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    tour.imageUrl,
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(width: 90, height: 90, color: AppColors.lightBorder),
                  ),
                ),
                Positioned(
                  top: 5,
                  left: 5,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(color: _badgeColor, borderRadius: BorderRadius.circular(5)),
                    child: Text(tour.badge,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 7.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        )),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(tour.title,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined,
                          size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                      const SizedBox(width: 2),
                      Text(tour.country,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                          )),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_outlined,
                          size: 11, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                      const SizedBox(width: 2),
                      Text('${tour.days} Days / ${tour.nights} Nights',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                          )),
                    ],
                  ),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: AppColors.gold),
                      const SizedBox(width: 3),
                      Text('${tour.rating}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      const SizedBox(width: 3),
                      Text('(${tour.reviewCount})',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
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
                      fontSize: 9,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Text('\$${tour.pricePerPerson.toInt()}',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.blue,
                    )),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.favorite_border,
                      size: 15, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
