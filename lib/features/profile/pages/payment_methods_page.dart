import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/payment_method_model.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultMethod = mockPaymentMethods.firstWhere((m) => m.isDefault);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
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
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      InkWell(
                        onTap: () => context.push(AppRoutes.notifications),
                        child: Icon(Icons.notifications_outlined,
                            size: 21, color: isDark ? Colors.white : AppColors.navy),
                      ),
                      Positioned(
                        right: -1,
                        top: -1,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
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
                  Text('Payment Methods',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Manage your saved cards and payment options',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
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
                            children: [
                              Icon(Icons.account_balance_wallet_outlined,
                                  size: 15, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
                              const SizedBox(width: 6),
                              Text('Default Payment Method',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: isDark ? Colors.white70 : AppColors.navy,
                                  )),
                            ],
                          ),
                          const SizedBox(height: 10),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.blue.withOpacity(0.12) : AppColors.infoBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  _CardBadge(method: defaultMethod),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(defaultMethod.title,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: isDark ? Colors.white : AppColors.navy,
                                            )),
                                        Text(defaultMethod.subtitle,
                                            style: TextStyle(
                                              fontFamily: 'Poppins',
                                              fontSize: 10.5,
                                              color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                            )),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: AppColors.blue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Text('Default',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                        )),
                                  ),
                                  Icon(Icons.chevron_right,
                                      size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Saved Cards',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                        Text('Edit',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                      ),
                      child: Column(
                        children: mockPaymentMethods.asMap().entries.map((entry) {
                          final isLast = entry.key == mockPaymentMethods.length - 1;
                          final method = entry.value;
                          return Column(
                            children: [
                              InkWell(
                                onTap: () {},
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    children: [
                                      _CardBadge(method: method),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(method.title,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w700,
                                                  color: isDark ? Colors.white : AppColors.navy,
                                                )),
                                            Text(method.subtitle,
                                                style: TextStyle(
                                                  fontFamily: 'Poppins',
                                                  fontSize: 10.5,
                                                  color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                                )),
                                          ],
                                        ),
                                      ),
                                      if (method.isDefault)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: AppColors.successBg,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: const Text('Default',
                                              style: TextStyle(
                                                fontFamily: 'Poppins',
                                                fontSize: 9.5,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.success,
                                              )),
                                        ),
                                      const SizedBox(width: 6),
                                      Icon(Icons.more_vert,
                                          size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                                    ],
                                  ),
                                ),
                              ),
                              if (!isLast)
                                Divider(
                                    height: 1,
                                    indent: 14,
                                    endIndent: 14,
                                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                            ],
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 18, color: Colors.white),
                        label: const Text('Add New Card',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            )),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'profile',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'profile'],
      ),
    );
  }
}

class _CardBadge extends StatelessWidget {
  final PaymentMethodModel method;
  const _CardBadge({required this.method});

  @override
  Widget build(BuildContext context) {
    switch (method.type) {
      case 'visa':
        return Container(
          width: 42,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: const Color(0xFFE0E0E0)),
          ),
          child: const Text('VISA',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 9,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1A1F71),
                fontStyle: FontStyle.italic,
              )),
        );
      case 'mastercard':
        return SizedBox(
          width: 42,
          height: 28,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                  left: 4,
                  child: CircleAvatar(radius: 10, backgroundColor: const Color(0xFFEB001B))),
              Positioned(
                  right: 4,
                  child: CircleAvatar(
                      radius: 10, backgroundColor: const Color(0xFFF79E1B).withOpacity(0.9))),
            ],
          ),
        );
      case 'paypal':
        return Container(
          width: 42,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(5)),
          child: const Text('PayPal',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: Color(0xFF003087),
              )),
        );
      case 'apple_pay':
        return Container(
          width: 42,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(5)),
          child: const Icon(Icons.apple, color: Colors.white, size: 16),
        );
      case 'wallet':
      default:
        return Container(
          width: 42,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.blue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(5),
          ),
          child: const Icon(Icons.account_balance_wallet, color: AppColors.blue, size: 16),
        );
    }
  }
}
