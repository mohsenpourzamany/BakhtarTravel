import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

final otpLoadingProvider = StateProvider<bool>((ref) => false);

class OtpPage extends ConsumerStatefulWidget {
  final String phone;
  const OtpPage({super.key, required this.phone});

  @override
  ConsumerState<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends ConsumerState<OtpPage> {
  final List<TextEditingController> _ctrls =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(6, (_) => FocusNode());

  Timer? _timer;
  int _secondsLeft = 47; // طبق طراحی شروع از ۴۷ ثانیه

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _secondsLeft = 47;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft == 0) {
        t.cancel();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _ctrls) {
      c.dispose();
    }
    for (final n in _nodes) {
      n.dispose();
    }
    super.dispose();
  }

  String get _code => _ctrls.map((c) => c.text).join();

  Future<void> _onVerify() async {
    if (_code.length != 6) {
      _showError('کد ۶ رقمی را کامل وارد کنید');
      return;
    }

    ref.read(otpLoadingProvider.notifier).state = true;

    try {
      final res = await Supabase.instance.client.auth.verifyOTP(
        type: OtpType.sms,
        phone: widget.phone,
        token: _code,
      );

      if (res.session != null && mounted) {
        context.go(AppRoutes.home);
      }
    } on AuthException catch (e) {
      if (mounted) _showError(e.message);
    } catch (_) {
      if (mounted) _showError('کد وارد شده اشتباه است');
    } finally {
      if (mounted) ref.read(otpLoadingProvider.notifier).state = false;
    }
  }

  Future<void> _onResend() async {
    try {
      await Supabase.instance.client.auth.signInWithOtp(phone: widget.phone);
      _startTimer();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('کد جدید ارسال شد')),
        );
      }
    } catch (_) {
      if (mounted) _showError('ارسال مجدد ناموفق بود');
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontFamily: 'Vazirmatn')),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  String get _minSec {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLoading = ref.watch(otpLoadingProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [
          // ── بک‌گراند فقط نیمه پایین صفحه ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: isDark ? 0.5 : 0.35,
              child: Image.asset(
                isDark
                    ? 'assets/images/BackgroundDarkBakhtar.png'
                    : 'assets/images/BackgroundLightBakhtar.png',
                fit: BoxFit.cover,
                height: 260,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
              child: Column(
                children: [
                  // ── نوار بالا ──
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: Icon(Icons.arrow_back,
                            color: isDark ? Colors.white : AppColors.navy),
                      ),
                    ],
                  ),

                  // ── لوگو ──
                  Image.asset(
                    'assets/logos/BakhtarTravelLogo-.png',
                    width: 150,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Verify your phone',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We have sent a 6-digit code to',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      color: isDark
                          ? Colors.white.withOpacity(0.6)
                          : AppColors.lightTextSecond,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // ── شماره موبایل با آیکون ویرایش ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.phone,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.sky,
                        ),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () => context.pop(), // برگشت برای ویرایش شماره
                        child: const Icon(Icons.edit_outlined,
                            size: 16, color: AppColors.sky),
                      ),
                    ],
                  ),

                  const SizedBox(height: 26),

                  // ── ۶ خانه ورود کد ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(6, (index) {
                      return _OtpBox(
                        controller: _ctrls[index],
                        focusNode: _nodes[index],
                        isDark: isDark,
                        isFirst: index == 0,
                        onChanged: (val) {
                          if (val.isNotEmpty && index < 5) {
                            _nodes[index + 1].requestFocus();
                          } else if (val.isEmpty && index > 0) {
                            _nodes[index - 1].requestFocus();
                          }
                          if (index == 5 && val.isNotEmpty) {
                            FocusScope.of(context).unfocus();
                          }
                          setState(() {});
                        },
                      );
                    }),
                  ),

                  const SizedBox(height: 16),

                  // ── شمارش معکوس ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Resend code in  ',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: isDark
                              ? Colors.white.withOpacity(0.6)
                              : AppColors.lightTextSecond,
                        ),
                      ),
                      Text(
                        _minSec,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.sky,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // ── باکس اطلاعیه امنیتی ──
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.blue.withOpacity(0.12)
                          : AppColors.infoBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: const BoxDecoration(
                            color: AppColors.blue,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.lock_outline,
                              color: Colors.white, size: 16),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Your verification code is sent securely and will expire shortly.',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12,
                              color: isDark ? Colors.white70 : AppColors.navy,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  // ── دکمه Verify ──
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _onVerify,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2.5),
                            )
                          : const Text(
                              'Verify',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ── ارسال مجدد ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Didn't receive the code? ",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: isDark
                              ? Colors.white.withOpacity(0.6)
                              : AppColors.lightTextSecond,
                        ),
                      ),
                      GestureDetector(
                        onTap: _secondsLeft == 0 ? _onResend : null,
                        child: Text(
                          'Resend Code',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: _secondsLeft == 0
                                ? AppColors.sky
                                : AppColors.sky.withOpacity(0.4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── خانه تک‌کاراکتری کد OTP ────────────────────────────────
class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isDark;
  final bool isFirst; // طبق طراحی، خانه فعال/اول border آبی پررنگ داره
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.isDark,
    required this.isFirst,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 52,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        onChanged: onChanged,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white : AppColors.navy,
        ),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: isDark ? AppColors.darkInputFill : Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isFirst
                  ? AppColors.blue
                  : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
              width: isFirst ? 1.8 : 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: isFirst
                  ? AppColors.blue
                  : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
              width: isFirst ? 1.8 : 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.blue, width: 1.8),
          ),
        ),
      ),
    );
  }
}
