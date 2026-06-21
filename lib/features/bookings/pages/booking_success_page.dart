import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../flights/models/flight_model.dart';

class BookingSuccessPage extends StatefulWidget {
  const BookingSuccessPage({super.key});

  @override
  State<BookingSuccessPage> createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final flight = mockFlights.first;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر: لوگو + دانلود ──
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Image.asset('assets/logos/BakhtarTravelLogo-.png',
                        height: 34, fit: BoxFit.contain, alignment: Alignment.centerLeft),
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                    ),
                    child: Icon(Icons.file_download_outlined,
                        size: 18, color: isDark ? Colors.white : AppColors.navy),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                child: Column(
                  children: [
                    // ── انیمیشن تیک سبز با کانفتی ──
                    SizedBox(
                      height: 110,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // کانفتی‌های دکوری
                          Positioned(top: 8, left: 30, child: _ConfettiDot(color: AppColors.lightBlue, size: 14)),
                          Positioned(top: 30, left: 8, child: _ConfettiDot(color: AppColors.gold, size: 8, isRing: true)),
                          Positioned(bottom: 10, left: 40, child: _ConfettiDot(color: AppColors.success, size: 10, isRing: true)),
                          Positioned(top: 4, right: 30, child: _ConfettiDot(color: AppColors.gold, size: 12)),
                          Positioned(top: 32, right: 8, child: _ConfettiDot(color: AppColors.success, size: 8, isRing: true)),
                          Positioned(bottom: 14, right: 36, child: _ConfettiDot(color: AppColors.blue, size: 9, isRing: true)),

                          ScaleTransition(
                            scale: _scaleAnim,
                            child: Container(
                              width: 76,
                              height: 76,
                              decoration: BoxDecoration(
                                color: AppColors.successBg,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.check, color: AppColors.success, size: 38),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text('Booking Successful!',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 21,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 6),
                    Text(
                      'Your booking has been confirmed and your\ne-ticket has been sent to your email.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5,
                        height: 1.5,
                        color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── Booking Reference ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Booking Reference  ',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 11.5,
                                color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                              )),
                          const Text('BT-12456789',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.blue,
                              )),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ── کارت پرواز ──
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text('${flight.fromCity} (${flight.fromCode})',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Icon(Icons.arrow_forward,
                                      size: 14,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                                  Text(' ${flight.toCity} (${flight.toCode})',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.successBg,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: const [
                                    Icon(Icons.check_circle, size: 11, color: AppColors.success),
                                    SizedBox(width: 3),
                                    Text('Confirmed',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.success,
                                        )),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor:
                                    isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                                child: Text(flight.airlineCode,
                                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700)),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(flight.airlineName,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: isDark ? Colors.white : AppColors.navy,
                                        )),
                                    Text('${flight.flightNumber}  •  Economy',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                  ],
                                ),
                              ),
                              Text('12 Jun, 2024',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 11,
                                    color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                  )),
                            ],
                          ),

                          const SizedBox(height: 14),

                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(flight.departTime,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text(flight.fromCode,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                      )),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(flight.duration,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10.5,
                                          color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                        )),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Divider(
                                                color: isDark
                                                    ? AppColors.darkBorder
                                                    : AppColors.lightBorder)),
                                        Icon(Icons.arrow_forward,
                                            size: 14,
                                            color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                      ],
                                    ),
                                    Text(
                                      flight.isDirect ? 'Direct' : '1 Stop',
                                      style: const TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.success,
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
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : AppColors.navy,
                                      )),
                                  Text(flight.toCode,
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 11,
                                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                      )),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(flight.fromAirport,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9.5,
                                    color: isDark ? Colors.white24 : AppColors.lightTextHint,
                                  )),
                              Text(flight.toAirport,
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 9.5,
                                    color: isDark ? Colors.white24 : AppColors.lightTextHint,
                                  )),
                            ],
                          ),

                          const SizedBox(height: 14),
                          Divider(
                              height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          const SizedBox(height: 12),

                          Row(
                            children: [
                              _MetaItem(
                                  icon: Icons.person_outline,
                                  label: 'Passengers',
                                  value: '1 Adult',
                                  isDark: isDark),
                              _MetaItem(
                                  icon: Icons.event_seat,
                                  label: 'Seat',
                                  value: '12C',
                                  isDark: isDark),
                              _MetaItem(
                                  icon: Icons.work_outline,
                                  label: 'Baggage',
                                  value: '20 kg',
                                  isDark: isDark),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ── E-ticket sent ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.email_outlined, color: AppColors.blue, size: 20),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('E-ticket sent to',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                                    )),
                                Text('ahmad.karimi@email.com',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.blue),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: const Text('Resend Email',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blue,
                                )),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── View My Bookings ──
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => context.go(AppRoutes.myBookings),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('View My Bookings',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            )),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ── Back to Home ──
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go(AppRoutes.home),
                        icon: Icon(Icons.home_outlined,
                            size: 16, color: isDark ? Colors.white : AppColors.navy),
                        label: Text('Back to Home',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(
                              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ── Need help ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: AppColors.blue.withOpacity(0.15),
                            child: const Icon(Icons.headset_mic_outlined,
                                color: AppColors.blue, size: 18),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Need help?',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text("We're here for you 24/7",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10.5,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => context.push(AppRoutes.supportChat),
                            icon: const Icon(Icons.headset_mic_outlined, size: 13, color: AppColors.blue),
                            label: const Text('Contact Support',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blue,
                                )),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: AppColors.blue),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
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

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _ConfettiDot extends StatelessWidget {
  final Color color;
  final double size;
  final bool isRing;

  const _ConfettiDot({required this.color, required this.size, this.isRing = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: isRing ? Colors.transparent : color,
        shape: BoxShape.circle,
        border: isRing ? Border.all(color: color, width: 2) : null,
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDark;

  const _MetaItem({required this.icon, required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 15, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          const SizedBox(width: 5),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 9,
                      color: isDark ? Colors.white38 : AppColors.lightTextHint,
                    )),
                Text(value,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
