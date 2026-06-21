import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

final favoritesFilterProvider = StateProvider<int>((ref) => 0);

class _FavItem {
  final String title;
  final String subtitle;
  final String imageUrl;
  final double? rating;
  final int? reviewCount;
  final String priceLabel; // From $320.00 / Night
  final String category;   // Hotels/Tours/Flights/Transfers

  const _FavItem({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.rating,
    this.reviewCount,
    required this.priceLabel,
    required this.category,
  });
}

const List<_FavItem> _hotels = [
  _FavItem(
    title: 'Ramada by Wyndham Dubai',
    subtitle: 'Dubai, United Arab Emirates',
    imageUrl: 'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400',
    rating: 4.5,
    reviewCount: 2348,
    priceLabel: 'From \$320.00 / Night',
    category: 'Hotels',
  ),
  _FavItem(
    title: 'Atlantis The Palm',
    subtitle: 'Dubai, United Arab Emirates',
    imageUrl: 'https://images.unsplash.com/photo-1582719508461-905c673771fd?w=400',
    rating: 4.7,
    reviewCount: 5120,
    priceLabel: 'From \$560.00 / Night',
    category: 'Hotels',
  ),
];

const List<_FavItem> _tours = [
  _FavItem(
    title: 'Cappadocia Red Tour',
    subtitle: 'Cappadocia, Turkey',
    imageUrl: 'https://images.unsplash.com/photo-1517760444937-f6397edcbbcd?w=400',
    rating: 4.8,
    reviewCount: 1256,
    priceLabel: 'From \$120.00 / Person',
    category: 'Tours',
  ),
  _FavItem(
    title: 'Ephesus & Pamukkale Tour',
    subtitle: 'Izmir, Turkey',
    imageUrl: 'https://images.unsplash.com/photo-1605538883669-825200433431?w=400',
    rating: 4.6,
    reviewCount: 987,
    priceLabel: 'From \$150.00 / Person',
    category: 'Tours',
  ),
];

const List<_FavItem> _flights = [
  _FavItem(
    title: 'DXB  →  IST',
    subtitle: 'Dubai → Istanbul  •  15 Jun 2025  •  Economy',
    imageUrl: 'https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400',
    priceLabel: 'From \$450.00',
    category: 'Flights',
  ),
  _FavItem(
    title: 'DXB  →  LHR',
    subtitle: 'Dubai → London  •  20 Jun 2025  •  Economy',
    imageUrl: 'https://images.unsplash.com/photo-1559268950-2d77ee9dc6ca?w=400',
    priceLabel: 'From \$620.00',
    category: 'Flights',
  ),
];

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  static const _filters = ['All (12)', 'Hotels (4)', 'Tours (3)', 'Flights (2)', 'Transfers (3)'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filter = ref.watch(favoritesFilterProvider);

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
                  Text('Favorites',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Your saved hotels, tours, flights and more',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 36,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final isActive = filter == i;
                  return InkWell(
                    onTap: () => ref.read(favoritesFilterProvider.notifier).state = i,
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
                      child: Text(_filters[i],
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
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionRow(title: 'Hotels', isDark: isDark),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: _FavCard(item: _hotels[0], isDark: isDark)),
                        const SizedBox(width: 10),
                        Expanded(child: _FavCard(item: _hotels[1], isDark: isDark)),
                      ],
                    ),

                    const SizedBox(height: 20),
                    _SectionRow(title: 'Tours', isDark: isDark),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: _FavCard(item: _tours[0], isDark: isDark)),
                        const SizedBox(width: 10),
                        Expanded(child: _FavCard(item: _tours[1], isDark: isDark)),
                      ],
                    ),

                    const SizedBox(height: 20),
                    _SectionRow(title: 'Flights', isDark: isDark),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(child: _FavCard(item: _flights[0], isDark: isDark)),
                        const SizedBox(width: 10),
                        Expanded(child: _FavCard(item: _flights[1], isDark: isDark)),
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
        activeTab: 'profile', // فیویریتس خودش تب جدا نداره؛ از پروفایل قابل دسترسیه
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'bookings', 'profile'],
      ),
    );
  }
}

class _SectionRow extends StatelessWidget {
  final String title;
  final bool isDark;

  const _SectionRow({required this.title, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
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
    );
  }
}

class _FavCard extends StatelessWidget {
  final _FavItem item;
  final bool isDark;

  const _FavCard({required this.item, required this.isDark});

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
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                child: Image.network(
                  item.imageUrl,
                  height: 90,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(height: 90, color: AppColors.lightBorder),
                ),
              ),
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.favorite, size: 13, color: AppColors.error),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text(item.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9,
                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                    )),
                if (item.rating != null) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 11, color: AppColors.success),
                      const SizedBox(width: 3),
                      Text('${item.rating}  (${item.reviewCount})',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 9,
                            color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                          )),
                    ],
                  ),
                ],
                const SizedBox(height: 3),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: item.priceLabel.split('\$')[0],
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        ),
                      ),
                      TextSpan(
                        text: '\$${item.priceLabel.split('\$')[1]}',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.blue,
                        ),
                      ),
                    ],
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
