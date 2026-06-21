import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/visa_model.dart';

class VisaApplicationPage extends StatelessWidget {
  final String visaId;
  const VisaApplicationPage({super.key, required this.visaId});

  static const _visaLabels = ['Visa Details', 'Personal Info', 'Documents', 'Review', 'Payment'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final visa = mockVisas.firstWhere((v) => v.id == visaId, orElse: () => mockVisas.first);

    String stayLabel() {
      if (visa.stayDays >= 180) return '${(visa.stayDays / 30).round()} Months';
      return '${visa.stayDays} Days';
    }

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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Visa Application',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text('Complete your application in few simple steps',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    BookingStepper(currentStep: 1, isDark: isDark, labels: _visaLabels),

                    const SizedBox(height: 16),

                    // ── Selected Visa ──
                    Text('Selected Visa',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.network(
                              visa.imageUrl,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  Container(width: 56, height: 56, color: AppColors.lightBorder),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(visa.country,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text('${visa.visaType}  •  ${stayLabel()}  •  ${visa.entryType}',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 9.5,
                                      color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                                    )),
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
                              Text('\$${visa.price.toInt()}',
                                  style: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.blue,
                                  )),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Visa Details',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                          child: _DropdownField(
                              label: 'Visa Type', value: visa.visaType, isDark: isDark),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _DropdownField(
                              label: 'Stay Duration', value: stayLabel(), isDark: isDark),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _DropdownField(
                              label: 'Entry Type', value: visa.entryType, isDark: isDark),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _DropdownField(
                              label: 'Processing Time',
                              value: visa.processingTime,
                              isDark: isDark,
                              hasInfo: true),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ── Important Note ──
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline, color: AppColors.blue, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Important Note',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(
                                    'Please ensure all information matches your passport details and documents.',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 10,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    _DropdownField(
                        label: 'Purpose of Visit', value: 'Tourism / Holiday', isDark: isDark),

                    const SizedBox(height: 16),

                    // ── What's included ──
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
                          Text("What's included?",
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 10),
                          _IncludedRow(
                              icon: Icons.description_outlined,
                              text: 'Visa application processing',
                              isDark: isDark),
                          const SizedBox(height: 8),
                          _IncludedRow(
                              icon: Icons.fact_check_outlined,
                              text: 'Document verification',
                              isDark: isDark),
                          const SizedBox(height: 8),
                          _IncludedRow(
                              icon: Icons.account_balance_outlined,
                              text: 'Embassy submission',
                              isDark: isDark),
                          const SizedBox(height: 8),
                          _IncludedRow(
                              icon: Icons.email_outlined, text: 'Email support', isDark: isDark),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── نوار پایین ──
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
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
                      Text('Total Amount',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                          )),
                      Text('\$${visa.price.toInt()}',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text('All taxes included',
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
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // مرحله بعد فرم اطلاعات شخصی است — فعلاً به‌عنوان placeholder
                          // می‌تونی این رو به مسیر بعدی وصل کنی وقتی صفحه‌اش رو ساختیم
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Save & Continue',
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
      bottomNavigationBar: MainBottomNav(activeTab: 'visa', isDark: isDark),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _DropdownField extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;
  final bool hasInfo;

  const _DropdownField({
    required this.label,
    required this.value,
    required this.isDark,
    this.hasInfo = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10.5,
                  color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                )),
            if (hasInfo) ...[
              const SizedBox(width: 4),
              Icon(Icons.info_outline,
                  size: 11, color: isDark ? Colors.white24 : AppColors.lightTextHint),
            ],
          ],
        ),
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
              Expanded(
                child: Text(value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
              ),
              Icon(Icons.keyboard_arrow_down,
                  size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
            ],
          ),
        ),
      ],
    );
  }
}

class _IncludedRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDark;

  const _IncludedRow({required this.icon, required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                color: isDark ? Colors.white70 : AppColors.navy,
              )),
        ),
        const Icon(Icons.check_circle, size: 16, color: AppColors.success),
      ],
    );
  }
}
