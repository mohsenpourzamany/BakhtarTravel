import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../../../shared/widgets/flight_summary_card.dart';
import '../models/flight_model.dart';

// ── کدوم نوع مسافر فعلاً انتخابه: Adult / Child / Infant ──
final passengerTypeProvider = StateProvider<int>((ref) => 0);

class PassengerInfoPage extends ConsumerStatefulWidget {
  const PassengerInfoPage({super.key});

  @override
  ConsumerState<PassengerInfoPage> createState() => _PassengerInfoPageState();
}

class _PassengerInfoPageState extends ConsumerState<PassengerInfoPage> {
  final _firstNameCtrl = TextEditingController(text: 'Ahmad');
  final _lastNameCtrl = TextEditingController(text: 'Karimi');
  final _dobCtrl = TextEditingController(text: '15 May 1990');
  final _passportNoCtrl = TextEditingController(text: 'L1234567');
  final _passportExpiryCtrl = TextEditingController(text: '20 May 2030');
  String _gender = 'Male';
  String _nationality = 'Afghanistan';

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _dobCtrl.dispose();
    _passportNoCtrl.dispose();
    _passportExpiryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final passengerType = ref.watch(passengerTypeProvider);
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
                    icon: Icon(Icons.arrow_back,
                        color: isDark ? Colors.white : AppColors.navy),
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

            // ── Stepper ──
            BookingStepper(currentStep: 3, isDark: isDark),
            const SizedBox(height: 16),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FlightSummaryCard(flight: flight, isDark: isDark),

                    const SizedBox(height: 18),

                    Text('Passenger Information',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),

                    const SizedBox(height: 10),

                    // ── انتخاب نوع مسافر: Adult / Child / Infant ──
                    Row(
                      children: [
                        Expanded(
                          child: _PassengerTypeCard(
                            label: 'Adult',
                            sub: '12+ years',
                            icon: Icons.person_outline,
                            count: 1,
                            isActive: passengerType == 0,
                            isDark: isDark,
                            onTap: () => ref.read(passengerTypeProvider.notifier).state = 0,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _PassengerTypeCard(
                            label: 'Child',
                            sub: '2–11 years',
                            icon: Icons.face_outlined,
                            count: 0,
                            isActive: passengerType == 1,
                            isDark: isDark,
                            onTap: () => ref.read(passengerTypeProvider.notifier).state = 1,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _PassengerTypeCard(
                            label: 'Infant',
                            sub: 'Under 2 years',
                            icon: Icons.child_care_outlined,
                            count: 0,
                            isActive: passengerType == 2,
                            isDark: isDark,
                            onTap: () => ref.read(passengerTypeProvider.notifier).state = 2,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Text('Adult Passenger 1',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),

                    const SizedBox(height: 12),

                    // ── جنسیت ──
                    Row(
                      children: [
                        _GenderRadio(
                          label: 'Male',
                          isSelected: _gender == 'Male',
                          isDark: isDark,
                          onTap: () => setState(() => _gender = 'Male'),
                        ),
                        const SizedBox(width: 24),
                        _GenderRadio(
                          label: 'Female',
                          isSelected: _gender == 'Female',
                          isDark: isDark,
                          onTap: () => setState(() => _gender = 'Female'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // ── First / Last Name ──
                    Row(
                      children: [
                        Expanded(
                          child: _FormField(
                            label: 'First Name (Given Name)',
                            controller: _firstNameCtrl,
                            isDark: isDark,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FormField(
                            label: 'Last Name (Family Name)',
                            controller: _lastNameCtrl,
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ── Date of Birth / Nationality ──
                    Row(
                      children: [
                        Expanded(
                          child: _FormField(
                            label: 'Date of Birth',
                            controller: _dobCtrl,
                            isDark: isDark,
                            icon: Icons.calendar_today_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _NationalityField(
                            label: 'Nationality',
                            value: _nationality,
                            isDark: isDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // ── Passport Number / Expiry ──
                    Row(
                      children: [
                        Expanded(
                          child: _FormField(
                            label: 'Passport Number',
                            controller: _passportNoCtrl,
                            isDark: isDark,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FormField(
                            label: 'Passport Expiry',
                            controller: _passportExpiryCtrl,
                            isDark: isDark,
                            icon: Icons.calendar_today_outlined,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // ── Add Frequent Flyer ──
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: isDark
                                ? AppColors.blue.withOpacity(0.4)
                                : AppColors.blue.withOpacity(0.25)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.add_circle_outline, color: AppColors.blue, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('Add Frequent Flyer (Optional)',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.blue,
                                )),
                          ),
                          Icon(Icons.keyboard_arrow_down,
                              color: isDark ? Colors.white38 : AppColors.lightTextHint),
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
                        onPressed: () => context.push(AppRoutes.seatSelection),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Continue to Extras',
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

class _PassengerTypeCard extends StatelessWidget {
  final String label;
  final String sub;
  final IconData icon;
  final int count;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _PassengerTypeCard({
    required this.label,
    required this.sub,
    required this.icon,
    required this.count,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: isActive
              ? (isDark ? AppColors.blue.withOpacity(0.15) : AppColors.infoBg)
              : (isDark ? AppColors.darkSurface : Colors.white),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive
                ? AppColors.blue
                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
            width: isActive ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: isActive ? AppColors.blue : (isDark ? Colors.white54 : AppColors.lightTextSecond)),
            const SizedBox(width: 6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: isActive
                            ? (isDark ? Colors.white : AppColors.navy)
                            : (isDark ? Colors.white70 : AppColors.navy),
                      )),
                  Text(sub,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 9,
                        color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),
            CircleAvatar(
              radius: 9,
              backgroundColor: isActive
                  ? AppColors.blue
                  : (isDark ? AppColors.darkSurface2 : AppColors.lightInputFill),
              child: Text('$count',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: isActive ? Colors.white : (isDark ? Colors.white54 : AppColors.lightTextSecond),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}

class _GenderRadio extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;

  const _GenderRadio({
    required this.label,
    required this.isSelected,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? AppColors.blue
                    : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
                width: 1.5,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: AppColors.blue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                color: isDark ? Colors.white : AppColors.navy,
              )),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isDark;
  final IconData? icon;

  const _FormField({
    required this.label,
    required this.controller,
    required this.isDark,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
            )),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            color: isDark ? Colors.white : AppColors.navy,
          ),
          decoration: InputDecoration(
            suffixIcon: icon != null
                ? Icon(icon, size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint)
                : null,
            filled: true,
            fillColor: isDark ? AppColors.darkInputFill : Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _NationalityField extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const _NationalityField({required this.label, required this.value, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
            )),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkInputFill : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
          child: Row(
            children: [
              const Text('🇦🇫', style: TextStyle(fontSize: 14)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(value,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ),
              Icon(Icons.keyboard_arrow_down,
                  size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
            ],
          ),
        ),
      ],
    );
  }
}
