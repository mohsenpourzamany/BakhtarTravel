import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../models/hotel_model.dart';

final hotelTermsAgreedProvider = StateProvider<bool>((ref) => true); // طبق طراحی از پیش تیک‌خورده

class HotelCheckoutPage extends ConsumerWidget {
  final String hotelId;
  final String roomId;

  const HotelCheckoutPage({super.key, required this.hotelId, required this.roomId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hotel = mockHotels.firstWhere((h) => h.id == hotelId, orElse: () => mockHotel);
    final room = hotel.rooms.firstWhere((r) => r.id == roomId, orElse: () => hotel.rooms.first);
    final agreed = ref.watch(hotelTermsAgreedProvider);

    const taxesAndFees = 90.0;
    final roomTotal = room.price;
    final totalPrice = roomTotal + taxesAndFees;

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

            BookingStepper(
              currentStep: 5,
              isDark: isDark,
              labels: BookingStepper.hotelLabels,
            ),

            const SizedBox(height: 16),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت هتل ──
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              hotel.imageUrl,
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
                                Text(hotel.name,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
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
                                        size: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 3),
                                    Text(hotel.location,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  children: [
                                    Icon(Icons.calendar_today_outlined,
                                        size: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 4),
                                    Text('12 Jun – 14 Jun, 2024 (2 Nights)',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Icon(Icons.people_outline,
                                        size: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    const SizedBox(width: 4),
                                    Text('2 Guests, 1 Room',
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
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => context.pop(),
                        child: Text('Change',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ),
                    ),

                    // ── Room Details ──
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              'https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=300',
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 70, height: 70, color: AppColors.lightBorder),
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
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('${room.bedType}  •  ${room.view}  •  ${room.sizeSqm} m²',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                    )),
                                const SizedBox(height: 3),
                                if (room.freeBreakfast) _RoomTag(text: 'Free breakfast'),
                                if (room.freeCancellation) _RoomTag(text: 'Free cancellation'),
                              ],
                            ),
                          ),
                          Text('Change',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? AppColors.sky : AppColors.blue,
                              )),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),
                    Text('Guest Details',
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
                          _GuestRow(label: 'Guest Name', value: 'Ahmad Karimi', isDark: isDark),
                          const SizedBox(height: 10),
                          _GuestRow(label: 'Email', value: 'ahmad.karimi@email.com', isDark: isDark),
                          const SizedBox(height: 10),
                          _GuestRow(label: 'Phone Number', value: '+971 50 123 4567', isDark: isDark),
                        ],
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text('Change',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ),
                    ),

                    const SizedBox(height: 4),
                    Text('Price Details',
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
                              label: 'Room Price (2 Nights)',
                              value: '\$${roomTotal.toStringAsFixed(2)}',
                              isDark: isDark),
                          const SizedBox(height: 8),
                          _PriceRow(
                              label: 'Taxes & Fees',
                              value: '\$${taxesAndFees.toStringAsFixed(2)}',
                              isDark: isDark),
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
                                    fontSize: 18,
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

                    const SizedBox(height: 14),

                    // ── چک‌باکس قوانین ──
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: agreed,
                              onChanged: (v) =>
                                  ref.read(hotelTermsAgreedProvider.notifier).state = v ?? false,
                              activeColor: AppColors.blue,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 2),
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11.5,
                                    color: isDark ? Colors.white70 : AppColors.navy,
                                  ),
                                  children: [
                                    const TextSpan(text: 'By continuing, you agree to the '),
                                    TextSpan(
                                      text: 'Terms & Conditions',
                                      style: TextStyle(
                                        color: isDark ? AppColors.sky : AppColors.blue,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: TextStyle(
                                        color: isDark ? AppColors.sky : AppColors.blue,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const TextSpan(text: '.'),
                                  ],
                                ),
                              ),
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
                      Text('\$${totalPrice.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text('Includes taxes and fees',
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
                        onPressed: agreed
                            ? () => context.push(AppRoutes.payment)
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Proceed to Payment',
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

class _GuestRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _GuestRow({required this.label, required this.value, required this.isDark});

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

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _PriceRow({required this.label, required this.value, required this.isDark});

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
              fontWeight: FontWeight.w500,
              color: isDark ? Colors.white : AppColors.navy,
            )),
      ],
    );
  }
}

class _RoomTag extends StatelessWidget {
  final String text;
  const _RoomTag({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 1),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 11, color: AppColors.success),
          const SizedBox(width: 3),
          Text(text, style: const TextStyle(fontFamily: 'Poppins', fontSize: 9.5, color: AppColors.success)),
        ],
      ),
    );
  }
}
