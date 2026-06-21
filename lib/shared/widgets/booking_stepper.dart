import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// نوار مراحل بالای صفحات رزرو (پرواز یا هتل)
/// currentStep از 1 شروع می‌شه. labels پیش‌فرض برای پرواز است؛
/// برای هتل از hotelLabels استفاده کن.
class BookingStepper extends StatelessWidget {
  final int currentStep;
  final bool isDark;
  final List<String> labels;

  const BookingStepper({
    super.key,
    required this.currentStep,
    required this.isDark,
    this.labels = _flightLabels,
  });

  static const _flightLabels = ['Search', 'Flights', 'Passengers', 'Seat', 'Payment'];
  static const hotelLabels = [
    'Search',
    'Select Room',
    'Guest Details',
    'Payment',
    'Review & Book'
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(labels.length * 2 - 1, (i) {
          // ایندکس‌های زوج = دایره مرحله، ایندکس‌های فرد = خط رابط
          if (i.isEven) {
            final stepIndex = i ~/ 2 + 1;
            return _StepCircle(
              stepNumber: stepIndex,
              label: labels[stepIndex - 1],
              isDone: stepIndex < currentStep,
              isActive: stepIndex == currentStep,
              isDark: isDark,
            );
          } else {
            final lineStep = (i + 1) ~/ 2;
            final isDone = lineStep < currentStep;
            return Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.only(bottom: 18),
                color: isDone
                    ? AppColors.blue
                    : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
              ),
            );
          }
        }),
      ),
    );
  }
}

class _StepCircle extends StatelessWidget {
  final int stepNumber;
  final String label;
  final bool isDone;
  final bool isActive;
  final bool isDark;

  const _StepCircle({
    required this.stepNumber,
    required this.label,
    required this.isDone,
    required this.isActive,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final filled = isDone || isActive;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: filled
                ? AppColors.blue
                : (isDark ? AppColors.darkSurface2 : Colors.white),
            shape: BoxShape.circle,
            border: filled
                ? null
                : Border.all(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  ),
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, color: Colors.white, size: 15)
                : Text(
                    '$stepNumber',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: isActive
                          ? Colors.white
                          : (isDark ? Colors.white38 : AppColors.lightTextHint),
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 9,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isActive
                ? AppColors.blue
                : (isDark ? Colors.white38 : AppColors.lightTextSecond),
          ),
        ),
      ],
    );
  }
}
