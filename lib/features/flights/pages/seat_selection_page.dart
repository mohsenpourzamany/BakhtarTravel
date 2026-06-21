import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../../../shared/widgets/flight_summary_card.dart';
import '../models/flight_model.dart';

enum SeatStatus { selected, available, occupied, unavailable }

class SeatInfo {
  final String row;
  final String col;
  final SeatStatus status;
  const SeatInfo(this.row, this.col, this.status);
  String get id => '$row$col';
}

// ── صندلی فعلاً انتخاب‌شده ──
final selectedSeatProvider = StateProvider<String>((ref) => '12C');

class SeatSelectionPage extends ConsumerWidget {
  const SeatSelectionPage({super.key});

  // ── نقشه صندلی نمونه — بعداً از API واقعی پر می‌شه ──
  static const List<String> _rows = ['10', '11', '12', '14', '15', '16', '17', '18'];
  static const List<String> _cols = ['A', 'B', 'C', 'D', 'E', 'F'];

  // ردیف‌هایی که کلاً غیرفعالن (مثل ردیف خروجی اضطراری در طراحی: 11 و 15)
  static const List<String> _unavailableRows = ['11', '15'];

  SeatStatus _statusFor(String row, String col, String selected) {
    final id = '$row$col';
    if (id == selected) return SeatStatus.selected;
    if (_unavailableRows.contains(row)) return SeatStatus.unavailable;
    // الگوی نمونه: ستون C و D همیشه occupied بجز ردیف انتخابی
    if (col == 'C' || col == 'D') return SeatStatus.occupied;
    return SeatStatus.available;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final selectedSeat = ref.watch(selectedSeatProvider);
    final flight = mockFlights.first;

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
                  const SizedBox(width: 40),
                ],
              ),
            ),

            BookingStepper(currentStep: 4, isDark: isDark),
            const SizedBox(height: 16),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FlightSummaryCard(flight: flight, isDark: isDark),

                    const SizedBox(height: 18),

                    Text('Seat Selection',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 2),
                    Text('Economy Class',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),
                    Container(height: 2, width: 90, color: AppColors.blue, margin: const EdgeInsets.only(top: 4)),

                    const SizedBox(height: 12),

                    // ── Legend ──
                    Wrap(
                      spacing: 14,
                      runSpacing: 8,
                      children: [
                        _LegendItem(color: AppColors.blue, label: 'Selected', isDark: isDark),
                        _LegendItem(
                            color: isDark ? AppColors.darkSurface2 : Colors.white,
                            border: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            label: 'Available',
                            isDark: isDark),
                        _LegendItem(
                            color: isDark ? Colors.white24 : const Color(0xFFCFD8DC),
                            label: 'Occupied',
                            isDark: isDark),
                        _LegendItem(
                            color: Colors.transparent,
                            border: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                            label: 'Unavailable',
                            isDark: isDark,
                            showX: true),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // ── نقشه هواپیما ──
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          // ── نوار بالا: دستشویی + سرویس ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.wc, size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                              const SizedBox(width: 24),
                              Icon(Icons.local_cafe_outlined,
                                  size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                            ],
                          ),
                          const SizedBox(height: 14),

                          // ── حروف ستون ──
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ..._cols.take(3).map((c) => _ColLabel(label: c, isDark: isDark)),
                              const SizedBox(width: 20),
                              ..._cols.skip(3).map((c) => _ColLabel(label: c, isDark: isDark)),
                            ],
                          ),

                          const SizedBox(height: 4),

                          // ── ردیف صندلی‌ها ──
                          ..._rows.map((row) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 20,
                                    child: Text(row,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10,
                                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                        )),
                                  ),
                                  const SizedBox(width: 6),
                                  ..._cols.take(3).map((col) => _SeatBox(
                                        status: _statusFor(row, col, selectedSeat),
                                        isDark: isDark,
                                        onTap: () {
                                          final status = _statusFor(row, col, selectedSeat);
                                          if (status == SeatStatus.available ||
                                              status == SeatStatus.selected) {
                                            ref.read(selectedSeatProvider.notifier).state =
                                                '$row$col';
                                          }
                                        },
                                      )),
                                  const SizedBox(width: 20),
                                  ..._cols.skip(3).map((col) => _SeatBox(
                                        status: _statusFor(row, col, selectedSeat),
                                        isDark: isDark,
                                        onTap: () {
                                          final status = _statusFor(row, col, selectedSeat);
                                          if (status == SeatStatus.available ||
                                              status == SeatStatus.selected) {
                                            ref.read(selectedSeatProvider.notifier).state =
                                                '$row$col';
                                          }
                                        },
                                      )),
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── Selected Seats ──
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
                              Text('Selected Seats',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white : AppColors.navy,
                                  )),
                              Text('1 of 1 selected',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11,
                                    color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                  )),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: AppColors.blue.withOpacity(0.15),
                                child: const Text('AK',
                                    style: TextStyle(
                                        fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.blue)),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text('Ahmad Karimi',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                              ),
                              Text(selectedSeat,
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Seat Information ──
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
                          Text('Seat Information',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(Icons.event_seat, color: AppColors.blue, size: 22),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(selectedSeat,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text('Window Seat',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 11,
                                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                      )),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          _SeatFeature(icon: Icons.airline_seat_legroom_extra, text: 'Extra legroom', isDark: isDark),
                          const SizedBox(height: 6),
                          _SeatFeature(icon: Icons.exit_to_app, text: 'Near emergency exit', isDark: isDark),
                          const SizedBox(height: 6),
                          _SeatFeature(icon: Icons.restaurant_outlined, text: 'Meal service', isDark: isDark),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── You can select 1 more seat ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, color: AppColors.blue, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('You can select 1 more seat',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('Add another seat for a more comfortable journey.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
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
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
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
                      Text('${flight.currency}${flight.price.toInt()}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                    ],
                  ),
                  const Spacer(),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => context.push(AppRoutes.payment),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Continue to Payment',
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

class _ColLabel extends StatelessWidget {
  final String label;
  final bool isDark;
  const _ColLabel({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 26,
      child: Text(label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white38 : AppColors.lightTextHint,
          )),
    );
  }
}

class _SeatBox extends StatelessWidget {
  final SeatStatus status;
  final bool isDark;
  final VoidCallback onTap;

  const _SeatBox({required this.status, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color? border;
    Widget? child;

    switch (status) {
      case SeatStatus.selected:
        bg = AppColors.blue;
        child = const Icon(Icons.event_seat, size: 12, color: Colors.white);
        break;
      case SeatStatus.available:
        bg = isDark ? AppColors.darkSurface2 : Colors.white;
        border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
        break;
      case SeatStatus.occupied:
        bg = isDark ? Colors.white24 : const Color(0xFFCFD8DC);
        break;
      case SeatStatus.unavailable:
        bg = Colors.transparent;
        border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
        child = Icon(Icons.close,
            size: 12, color: isDark ? Colors.white24 : AppColors.lightTextHint);
        break;
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 22,
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(5),
          border: border != null ? Border.all(color: border) : null,
        ),
        child: child,
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color? border;
  final String label;
  final bool isDark;
  final bool showX;

  const _LegendItem({
    required this.color,
    this.border,
    required this.label,
    required this.isDark,
    this.showX = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 13,
          height: 13,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: border != null ? Border.all(color: border!) : null,
          ),
          child: showX
              ? Icon(Icons.close, size: 9, color: isDark ? Colors.white24 : AppColors.lightTextHint)
              : null,
        ),
        const SizedBox(width: 4),
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
            )),
      ],
    );
  }
}

class _SeatFeature extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDark;

  const _SeatFeature({required this.icon, required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
        const SizedBox(width: 8),
        Text(text,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              color: isDark ? Colors.white70 : AppColors.navy,
            )),
      ],
    );
  }
}
