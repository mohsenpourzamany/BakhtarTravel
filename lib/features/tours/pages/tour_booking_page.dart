import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../models/tour_model.dart';

final tourAdultsProvider = StateProvider<int>((ref) => 2);
final tourChildrenProvider = StateProvider<int>((ref) => 1);
final tourInfantsProvider = StateProvider<int>((ref) => 0);

class TourBookingPage extends ConsumerWidget {
  final String tourId;
  const TourBookingPage({super.key, required this.tourId});

  static const _tourLabels = ['Tour Details', 'Travellers', 'Payment', 'Review & Book'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tour = mockTours.firstWhere((t) => t.id == tourId, orElse: () => mockTour);

    final adults = ref.watch(tourAdultsProvider);
    final children = ref.watch(tourChildrenProvider);
    final infants = ref.watch(tourInfantsProvider);

    final adultsTotal = tour.pricePerPerson * adults;
    final childrenTotal = tour.childPrice * children;
    const discount = 100.0;
    final totalPrice = adultsTotal + childrenTotal - discount;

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

            BookingStepper(currentStep: 1, isDark: isDark, labels: _tourLabels),
            const SizedBox(height: 16),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت تور ──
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
                              tour.imageUrl,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 80, height: 80, color: AppColors.lightBorder),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.successBg,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(tour.badge,
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 8.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.success,
                                      )),
                                ),
                                Text(tour.title,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Row(
                                  children: [
                                    Icon(Icons.location_on_outlined,
                                        size: 10, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 2),
                                    Expanded(
                                      child: Text(tour.cities.join(', '),
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 9.5,
                                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                          )),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_outlined,
                                        size: 10, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 3),
                                    Text('${tour.days} Days / ${tour.nights} Nights',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                    const SizedBox(width: 5),
                                    Icon(Icons.groups_outlined,
                                        size: 10, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 3),
                                    Text(tour.tourType,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, size: 11, color: AppColors.gold),
                                    const SizedBox(width: 3),
                                    Text('${tour.rating}  (${tour.reviewCount} reviews)',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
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
                              Text('From',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                  )),
                              Text('\$${tour.pricePerPerson.toInt()}',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                              Text('Per Person',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 8,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),
                    Text('Select Date',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('Select travel date',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13,
                                  color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                )),
                          ),
                          Icon(Icons.keyboard_arrow_down,
                              color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),
                    Text('Travellers',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: _TravellerCounter(
                            label: 'Adults',
                            sub: '12+ years',
                            count: adults,
                            isDark: isDark,
                            onDecrement: adults > 1
                                ? () => ref.read(tourAdultsProvider.notifier).state--
                                : null,
                            onIncrement: () => ref.read(tourAdultsProvider.notifier).state++,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _TravellerCounter(
                            label: 'Children',
                            sub: '2 – 11 years',
                            count: children,
                            isDark: isDark,
                            onDecrement: children > 0
                                ? () => ref.read(tourChildrenProvider.notifier).state--
                                : null,
                            onIncrement: () => ref.read(tourChildrenProvider.notifier).state++,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _TravellerCounter(
                            label: 'Infants',
                            sub: 'Under 2 years',
                            count: infants,
                            isDark: isDark,
                            onDecrement: infants > 0
                                ? () => ref.read(tourInfantsProvider.notifier).state--
                                : null,
                            onIncrement: () => ref.read(tourInfantsProvider.notifier).state++,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('* Children under 2 years are free of charge.',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          fontStyle: FontStyle.italic,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                        )),

                    const SizedBox(height: 18),
                    Text('Price Summary',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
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
                          _PriceRow(
                              label: '\$${tour.pricePerPerson.toInt()}.00  ×  $adults Adults',
                              value: '\$${adultsTotal.toStringAsFixed(2)}',
                              isDark: isDark),
                          if (children > 0) ...[
                            const SizedBox(height: 8),
                            _PriceRow(
                                label: '\$${tour.childPrice.toInt()}.00  ×  $children Child',
                                value: '\$${childrenTotal.toStringAsFixed(2)}',
                                isDark: isDark),
                          ],
                          const SizedBox(height: 8),
                          _PriceRow(
                              label: 'Discount',
                              value: '-\$${discount.toStringAsFixed(2)}',
                              isDark: isDark,
                              valueColor: AppColors.success),
                          const SizedBox(height: 10),
                          Divider(
                              height: 1,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total Price',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                    color: isDark ? Colors.white : AppColors.navy,
                                  )),
                              Text('\$${totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                            ],
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Text('Includes taxes and fees',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 9.5,
                                  color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                )),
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
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(Icons.shield_outlined,
                          size: 16, color: isDark ? AppColors.sky : AppColors.blue),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Secure Booking',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: isDark ? Colors.white : AppColors.navy,
                                )),
                            Text('Your booking is safe with us',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 9,
                                  color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                )),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 48,
                          child: ElevatedButton(
                            onPressed: () => context.push(AppRoutes.payment),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            child: const Text('Continue to Payment',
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

class _TravellerCounter extends StatelessWidget {
  final String label;
  final String sub;
  final int count;
  final bool isDark;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  const _TravellerCounter({
    required this.label,
    required this.sub,
    required this.count,
    required this.isDark,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.navy,
              )),
          Text(sub,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 8.5,
                color: isDark ? Colors.white38 : AppColors.lightTextSecond,
              )),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _CounterBtn(icon: Icons.remove, onTap: onDecrement, isDark: isDark),
              Text('$count',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : AppColors.navy,
                  )),
              _CounterBtn(icon: Icons.add, onTap: onIncrement, isDark: isDark),
            ],
          ),
        ],
      ),
    );
  }
}

class _CounterBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool isDark;

  const _CounterBtn({required this.icon, required this.onTap, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final isEnabled = onTap != null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Icon(icon,
            size: 14,
            color: isEnabled
                ? (isDark ? AppColors.sky : AppColors.blue)
                : (isDark ? Colors.white12 : AppColors.lightTextHint)),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final Color? valueColor;

  const _PriceRow({required this.label, required this.value, required this.isDark, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5,
              color: isDark ? Colors.white70 : AppColors.navy,
            )),
        Text(value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: valueColor ?? (isDark ? Colors.white : AppColors.navy),
            )),
      ],
    );
  }
}
