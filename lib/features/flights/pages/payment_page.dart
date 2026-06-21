import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/booking_stepper.dart';
import '../../../shared/widgets/flight_summary_card.dart';
import '../models/flight_model.dart';

enum PaymentMethod { card, applePay, bankTransfer, payAtOffice }

final paymentMethodProvider = StateProvider<PaymentMethod>((ref) => PaymentMethod.card);

class PaymentPage extends ConsumerStatefulWidget {
  const PaymentPage({super.key});

  @override
  ConsumerState<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends ConsumerState<PaymentPage> {
  final _cardNumberCtrl = TextEditingController(text: '1234 5678 9012 3456');
  final _expiryCtrl = TextEditingController();
  final _cvvCtrl = TextEditingController(text: '123');
  final _nameCtrl = TextEditingController(text: 'AHMAD KARIMI');

  bool _isProcessing = false;

  @override
  void dispose() {
    _cardNumberCtrl.dispose();
    _expiryCtrl.dispose();
    _cvvCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _onPay() async {
    setState(() => _isProcessing = true);

    // ── شبیه‌سازی پردازش پرداخت — بعداً با Stripe API واقعی جایگزین می‌شه ──
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() => _isProcessing = false);
      context.push(AppRoutes.bookingSuccess);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final method = ref.watch(paymentMethodProvider);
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

            BookingStepper(currentStep: 5, isDark: isDark),
            const SizedBox(height: 16),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FlightSummaryCard(flight: flight, isDark: isDark),

                    const SizedBox(height: 18),

                    Text('Payment',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 2),
                    Text('Choose a payment method',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    // ── Credit / Debit Card ──
                    _PaymentOption(
                      isSelected: method == PaymentMethod.card,
                      isDark: isDark,
                      onTap: () => ref.read(paymentMethodProvider.notifier).state = PaymentMethod.card,
                      icon: Icons.credit_card,
                      title: 'Credit / Debit Card',
                      subtitle: 'Pay securely using your card',
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _CardBadge(label: 'VISA', color: const Color(0xFF1A1F71)),
                          const SizedBox(width: 4),
                          _CardBadge(label: '●●', color: const Color(0xFFEB001B), isMastercard: true),
                          const SizedBox(width: 4),
                          _CardBadge(label: 'Pay', color: isDark ? Colors.white24 : Colors.black87, isApple: true),
                        ],
                      ),
                      expandedChild: method == PaymentMethod.card
                          ? Padding(
                              padding: const EdgeInsets.only(top: 14),
                              child: Column(
                                children: [
                                  _CardFormField(
                                    label: 'Card Number',
                                    controller: _cardNumberCtrl,
                                    isDark: isDark,
                                    icon: Icons.credit_card,
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _CardFormField(
                                          label: 'Expiry Date',
                                          controller: _expiryCtrl,
                                          isDark: isDark,
                                          hint: 'MM / YY',
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: _CardFormField(
                                          label: 'CVV',
                                          controller: _cvvCtrl,
                                          isDark: isDark,
                                          icon: Icons.info_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  _CardFormField(
                                    label: 'Cardholder Name',
                                    controller: _nameCtrl,
                                    isDark: isDark,
                                  ),
                                ],
                              ),
                            )
                          : null,
                    ),

                    const SizedBox(height: 10),

                    // ── Apple Pay ──
                    _PaymentOption(
                      isSelected: method == PaymentMethod.applePay,
                      isDark: isDark,
                      onTap: () =>
                          ref.read(paymentMethodProvider.notifier).state = PaymentMethod.applePay,
                      icon: Icons.apple,
                      title: 'Apple Pay',
                      subtitle: 'Pay quickly and securely',
                      trailing: _CardBadge(
                          label: 'Pay', color: isDark ? Colors.white24 : Colors.black87, isApple: true),
                    ),

                    const SizedBox(height: 10),

                    // ── Bank Transfer ──
                    _PaymentOption(
                      isSelected: method == PaymentMethod.bankTransfer,
                      isDark: isDark,
                      onTap: () => ref.read(paymentMethodProvider.notifier).state =
                          PaymentMethod.bankTransfer,
                      icon: Icons.account_balance_outlined,
                      title: 'Bank Transfer',
                      subtitle: 'Complete the payment via bank transfer',
                      trailing: Icon(Icons.account_balance_outlined,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint),
                    ),

                    const SizedBox(height: 10),

                    // ── Pay at Office ──
                    _PaymentOption(
                      isSelected: method == PaymentMethod.payAtOffice,
                      isDark: isDark,
                      onTap: () => ref.read(paymentMethodProvider.notifier).state =
                          PaymentMethod.payAtOffice,
                      icon: Icons.store_outlined,
                      title: 'Pay at Office',
                      subtitle: 'Pay in person at Bakhtar Travel office',
                      trailing: Icon(Icons.store_outlined,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint),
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
              child: Column(
                children: [
                  Row(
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
                            onPressed: _isProcessing ? null : _onPay,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.blue,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: _isProcessing
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        color: Colors.white, strokeWidth: 2.5),
                                  )
                                : const Text('Pay Securely',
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
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_outline,
                          size: 12, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                      const SizedBox(width: 4),
                      Text('Your payment information is encrypted and secure',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10,
                            color: isDark ? Colors.white38 : AppColors.lightTextHint,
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

class _PaymentOption extends StatelessWidget {
  final bool isSelected;
  final bool isDark;
  final VoidCallback onTap;
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;
  final Widget? expandedChild;

  const _PaymentOption({
    required this.isSelected,
    required this.isDark,
    required this.onTap,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
    this.expandedChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isSelected
              ? AppColors.blue
              : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
          width: isSelected ? 1.5 : 1,
        ),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            child: Row(
              children: [
                Container(
                  width: 20,
                  height: 20,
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
                            width: 11,
                            height: 11,
                            decoration: const BoxDecoration(
                                color: AppColors.blue, shape: BoxShape.circle),
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      Text(subtitle,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.5,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                          )),
                    ],
                  ),
                ),
                trailing,
              ],
            ),
          ),
          if (expandedChild != null) expandedChild!,
        ],
      ),
    );
  }
}

class _CardFormField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool isDark;
  final IconData? icon;
  final String? hint;

  const _CardFormField({
    required this.label,
    required this.controller,
    required this.isDark,
    this.icon,
    this.hint,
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
            hintText: hint,
            hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: isDark ? Colors.white24 : AppColors.lightTextHint,
            ),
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

class _CardBadge extends StatelessWidget {
  final String label;
  final Color color;
  final bool isMastercard;
  final bool isApple;

  const _CardBadge({
    required this.label,
    required this.color,
    this.isMastercard = false,
    this.isApple = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isApple) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.apple, size: 10, color: Colors.white),
            const SizedBox(width: 2),
            Text(label, style: const TextStyle(fontSize: 9, color: Colors.white)),
          ],
        ),
      );
    }
    if (isMastercard) {
      return SizedBox(
        width: 26,
        height: 16,
        child: Stack(
          children: [
            Positioned(left: 0, child: CircleAvatar(radius: 7, backgroundColor: const Color(0xFFEB001B))),
            Positioned(left: 8, child: CircleAvatar(radius: 7, backgroundColor: const Color(0xFFF79E1B).withOpacity(0.9))),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: color.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: color)),
    );
  }
}
