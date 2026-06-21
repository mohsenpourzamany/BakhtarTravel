import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/theme/app_colors.dart';

final forgotPassLoadingProvider = StateProvider<bool>((ref) => false);

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() =>
      _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSendLink() async {
    if (!_formKey.currentState!.validate()) return;

    ref.read(forgotPassLoadingProvider.notifier).state = true;
    try {
      await Supabase.instance.client.auth.resetPasswordForEmail(
        _emailCtrl.text.trim(),
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لینک بازیابی به ایمیل شما ارسال شد')),
        );
      }
    } catch (_) {
      if (mounted) _showError('خطا در ارسال ایمیل. دوباره تلاش کنید.');
    } finally {
      if (mounted) ref.read(forgotPassLoadingProvider.notifier).state = false;
    }
  }

  // ── بازیابی با شماره موبایل (مسیر جایگزین طبق طراحی) ──
  void _onResetWithPhone() {
    // می‌تونی اینجا به یه صفحه/فرم ورود شماره موبایل هدایت کنی
    // فعلاً پیام راهنما نشون می‌دیم
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('بازیابی با شماره موبایل به‌زودی فعال می‌شود')),
    );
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLoading = ref.watch(forgotPassLoadingProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [
          // ── بک‌گراند مسجد فقط پایین صفحه (طبق طراحی) ──
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Opacity(
              opacity: isDark ? 0.6 : 0.4,
              child: Image.asset(
                isDark
                    ? 'assets/images/BackgroundDarkBakhtar.png'
                    : 'assets/images/BackgroundLightBakhtar.png',
                fit: BoxFit.cover,
                height: 280,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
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
                    width: 160,
                    fit: BoxFit.contain,
                  ),

                  const SizedBox(height: 20),

                  Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Don't worry! Enter your email address and\nwe'll send you a link to reset your password.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 13,
                      height: 1.5,
                      color: isDark
                          ? Colors.white.withOpacity(0.6)
                          : AppColors.lightTextSecond,
                    ),
                  ),

                  const SizedBox(height: 28),

                  Form(
                    key: _formKey,
                    child: TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        color: isDark ? Colors.white : AppColors.navy,
                      ),
                      validator: (v) {
                        if (v == null || !v.contains('@')) {
                          return 'ایمیل معتبر وارد کنید';
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: 'Email Address',
                        hintStyle: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                        ),
                        prefixIcon: Icon(Icons.email_outlined,
                            size: 20,
                            color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        filled: true,
                        fillColor: isDark ? AppColors.darkInputFill : Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: AppColors.blue, width: 1.5),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ── دکمه Send Reset Link ──
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : _onSendLink,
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
                              'Send Reset Link',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── or ──
                  Row(
                    children: [
                      Expanded(
                          child: Divider(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder)),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'or',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: isDark ? Colors.white38 : AppColors.lightTextSecond,
                          ),
                        ),
                      ),
                      Expanded(
                          child: Divider(
                              color: isDark
                                  ? AppColors.darkBorder
                                  : AppColors.lightBorder)),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // ── دکمه Reset using Phone Number (outline) ──
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: _onResetWithPhone,
                      icon: const Icon(Icons.smartphone_outlined,
                          color: AppColors.blue, size: 20),
                      label: const Text(
                        'Reset using Phone Number',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.blue,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isDark ? AppColors.darkInputFill : Colors.white,
                        side: const BorderSide(color: AppColors.blue, width: 1.2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // ── Back to Login ──
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Text(
                      'Back to Login',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.sky,
                      ),
                    ),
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
