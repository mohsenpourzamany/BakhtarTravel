import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../models/flight_model.dart';

class FlightDetailsPage extends StatefulWidget {
  final String flightId;
  const FlightDetailsPage({super.key, required this.flightId});

  @override
  State<FlightDetailsPage> createState() => _FlightDetailsPageState();
}

class _FlightDetailsPageState extends State<FlightDetailsPage> {
  bool _isFavorite = false;
  bool _detailsExpanded = true; // طبق طراحی، از پیش بازه

  /// قبل از ادامه به مراحل رزرو، چک می‌کنیم کاربر لاگین کرده یا نه.
  /// اگه لاگین نکرده، اول می‌فرستیمش Login و بعد از موفقیت برمی‌گردونیمش
  /// به همین صفحه جزئیات پرواز (با extra: flightId) تا بتونه ادامه بده.
  void _onContinueToBooking(BuildContext context, String flightId) {
    final session = Supabase.instance.client.auth.currentSession;

    if (session != null) {
      // کاربر لاگین است → مستقیم برو مرحله بعد
      context.push(AppRoutes.passengerInfo);
    } else {
      // کاربر مهمان است → اول Login، بعد از موفقیت برگرد همین‌جا
      context.push(
        '${AppRoutes.login}?redirect=${Uri.encodeComponent('${AppRoutes.flightDetails}?id=$flightId')}',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // پیدا کردن پرواز از داده‌های نمونه؛ اگه پیدا نشد، اولی رو نشون بده
    final flight = mockFlights.firstWhere(
      (f) => f.id == widget.flightId,
      orElse: () => mockFlights.first,
    );

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر: برگشت + لوگو + share + heart ──
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.arrow_back,
                        color: isDark ? Colors.white : AppColors.navy),
                  ),
                  Expanded(
                    child: Center(
                      child: Image.asset(
                        'assets/logos/BakhtarTravelLogo-.png',
                        height: 32,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Icon(Icons.share_outlined,
                      size: 20, color: isDark ? Colors.white : AppColors.navy),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                    child: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      size: 20,
                      color: _isFavorite
                          ? AppColors.error
                          : (isDark ? Colors.white : AppColors.navy),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── کارت اصلی پرواز ──
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (flight.isBest)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('Best',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.success,
                                  )),
                            ),

                          const SizedBox(height: 10),

                          // ── ایرلاین + قیمت ──
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor:
                                    isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                                child: Text(flight.airlineCode,
                                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700)),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(flight.airlineName,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    Text(flight.flightNumber,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text('${flight.currency}${flight.price.toInt()}',
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 21,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.blue,
                                      )),
                                  Text('Per Passenger',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10,
                                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                      )),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 18),

                          // ── مسیر بزرگ ──
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(flight.departTime,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text(flight.fromCode,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                      )),
                                  Text(flight.fromCity,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10.5,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                      )),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(flight.duration,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 11,
                                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                        )),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Divider(
                                                color: isDark
                                                    ? AppColors.darkBorder
                                                    : AppColors.lightBorder)),
                                        Icon(Icons.flight,
                                            size: 16,
                                            color: isDark ? AppColors.sky : AppColors.blue),
                                        Expanded(
                                            child: Divider(
                                                color: isDark
                                                    ? AppColors.darkBorder
                                                    : AppColors.lightBorder)),
                                      ],
                                    ),
                                    Text(
                                      flight.isDirect ? 'Direct' : '1 Stop',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: flight.isDirect
                                            ? AppColors.success
                                            : AppColors.warning,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(flight.arriveTime,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text(flight.toCode,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                      )),
                                  Text(flight.toCity,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10.5,
                                        color: isDark ? Colors.white38 : AppColors.lightTextHint,
                                      )),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),
                          Divider(
                              height: 1,
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          const SizedBox(height: 14),

                          // ── Date / Class / Baggage ──
                          Row(
                            children: [
                              _InfoCell(
                                icon: Icons.calendar_today_outlined,
                                label: 'Date',
                                value: '12 Jun, 2024',
                                isDark: isDark,
                              ),
                              _InfoCell(
                                icon: Icons.person_outline,
                                label: 'Class',
                                value: flight.travelClass,
                                isDark: isDark,
                              ),
                              _InfoCell(
                                icon: Icons.work_outline,
                                label: 'Baggage',
                                value: '${flight.baggageKg} kg',
                                isDark: isDark,
                                trailing: Icon(Icons.keyboard_arrow_down,
                                    size: 16,
                                    color: isDark ? Colors.white38 : AppColors.lightTextHint),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Flight Details (آکاردئون) ──
                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () => setState(() => _detailsExpanded = !_detailsExpanded),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('Flight Details',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Icon(
                                    _detailsExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (_detailsExpanded)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                              child: Column(
                                children: [
                                  // ── Timeline دو نقطه‌ای ──
                                  IntrinsicHeight(
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              width: 10,
                                              height: 10,
                                              decoration: const BoxDecoration(
                                                color: AppColors.blue,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                width: 1.5,
                                                color: isDark
                                                    ? AppColors.darkBorder
                                                    : AppColors.lightBorder,
                                              ),
                                            ),
                                            Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                shape: BoxShape.circle,
                                                border: Border.all(color: AppColors.blue, width: 2),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(flight.departTime,
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w700,
                                                        color: isDark ? Colors.white : AppColors.navy,
                                                      )),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          '${flight.fromCode}  ${flight.fromCity}',
                                                          style: TextStyle(
                                                            fontFamily: 'Poppins',
                                                            fontSize: 12.5,
                                                            fontWeight: FontWeight.w600,
                                                            color: isDark
                                                                ? Colors.white
                                                                : AppColors.navy,
                                                          ),
                                                        ),
                                                        Text(flight.fromAirport,
                                                            style: TextStyle(
                                                              fontFamily: 'Poppins',
                                                              fontSize: 10.5,
                                                              color: isDark
                                                                  ? Colors.white38
                                                                  : AppColors.lightTextSecond,
                                                            )),
                                                      ],
                                                    ),
                                                  ),
                                                  Text(flight.duration,
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        fontSize: 10.5,
                                                        color: isDark
                                                            ? Colors.white38
                                                            : AppColors.lightTextSecond,
                                                      )),
                                                ],
                                              ),
                                              const SizedBox(height: 28),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(flight.arriveTime,
                                                      style: TextStyle(
                                                        fontFamily: 'Poppins',
                                                        fontSize: 13,
                                                        fontWeight: FontWeight.w700,
                                                        color: isDark ? Colors.white : AppColors.navy,
                                                      )),
                                                  const SizedBox(width: 8),
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          '${flight.toCode}  ${flight.toCity}',
                                                          style: TextStyle(
                                                            fontFamily: 'Poppins',
                                                            fontSize: 12.5,
                                                            fontWeight: FontWeight.w600,
                                                            color: isDark
                                                                ? Colors.white
                                                                : AppColors.navy,
                                                          ),
                                                        ),
                                                        Text(flight.toAirport,
                                                            style: TextStyle(
                                                              fontFamily: 'Poppins',
                                                              fontSize: 10.5,
                                                              color: isDark
                                                                  ? Colors.white38
                                                                  : AppColors.lightTextSecond,
                                                            )),
                                                      ],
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

                                  const SizedBox(height: 14),
                                  Divider(
                                      height: 1,
                                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                                  const SizedBox(height: 12),

                                  // ── Flight / Aircraft / Duration ──
                                  Row(
                                    children: [
                                      _MetaCell(label: 'Flight', value: flight.flightNumber, isDark: isDark),
                                      _MetaCell(label: 'Aircraft', value: flight.aircraft, isDark: isDark),
                                      _MetaCell(label: 'Duration', value: flight.duration, isDark: isDark),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── Book with confidence ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.shield_outlined, color: AppColors.blue, size: 22),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Book with confidence',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('Free cancellation within 24 hours',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                          Text('Learn More',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? AppColors.sky : AppColors.blue,
                              )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── نوار پایین: دکمه Continue + Total Price ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBackground : Colors.white,
                border: Border(
                  top: BorderSide(
                      color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _onContinueToBooking(context, flight.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('Continue to Booking',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          )),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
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
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                    color: isDark ? Colors.white : AppColors.navy,
                                  )),
                            ],
                          ),
                          const SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down,
                              size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        ],
                      ),
                      Text('Price Breakdown',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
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
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _InfoCell extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;
  final Widget? trailing;

  const _InfoCell({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9.5,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Row(
                  children: [
                    Flexible(
                      child: Text(value,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                    ),
                    if (trailing != null) trailing!,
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

class _MetaCell extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _MetaCell({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                color: isDark ? Colors.white38 : AppColors.lightTextHint,
              )),
          const SizedBox(height: 2),
          Text(value,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : AppColors.navy,
              )),
        ],
      ),
    );
  }
}
