import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

// ── Provider برای وضعیت loading ──────────────────────────
final loginLoadingProvider = StateProvider<bool>((ref) => false);

class LoginPage extends ConsumerStatefulWidget {
  // اگه از یه صفحه دیگه (مثل Flight Details) به اینجا هدایت شده باشیم،
  // این مسیر همون صفحه‌ست تا بعد از لاگین موفق بهش برگردیم.
  final String? redirectTo;

  const LoginPage({super.key, this.redirectTo});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscurePass = true; // نمایش/مخفی کردن پسورد

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  // ── ورود با ایمیل و پسورد ────────────────────────────────
  Future<void> _onLogin() async {
    if (!_formKey.currentState!.validate()) return;

    ref.read(loginLoadingProvider.notifier).state = true;

    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
      );
      if (mounted) {
        // اگه از یه صفحه دیگه ریدایرکت شده بودیم، برگرد همونجا
        if (widget.redirectTo != null && widget.redirectTo!.isNotEmpty) {
          context.go(widget.redirectTo!);
        } else {
          context.go(AppRoutes.home);
        }
      }
    } on AuthException catch (e) {
      if (mounted) _showError(e.message);
    } catch (_) {
      if (mounted) _showError('خطایی رخ داد. دوباره تلاش کنید.');
    } finally {
      if (mounted) {
        ref.read(loginLoadingProvider.notifier).state = false;
      }
    }
  }

  // ── ورود با Google ────────────────────────────────────────
  Future<void> _onGoogle() async {
    try {
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'io.supabase.bakhtartravel://login-callback',
      );
    } catch (_) {
      if (mounted) _showError('ورود با Google ناموفق بود.');
    }
  }

  // ── ورود با Apple ─────────────────────────────────────────
  Future<void> _onApple() async {
    try {
      await Supabase.instance.client.auth.signInWithOAuth(
        OAuthProvider.apple,
        redirectTo: 'io.supabase.bakhtartravel://login-callback',
      );
    } catch (_) {
      if (mounted) _showError('ورود با Apple ناموفق بود.');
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLoading = ref.watch(loginLoadingProvider);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── بک‌گراند ──
          Image.asset(
            isDark
                ? 'assets/images/BackgroundDarkBakhtar.png'
                : 'assets/images/BackgroundLightBakhtar.png',
            fit: BoxFit.cover,
          ),

          SafeArea(
            child: Column(
              children: [
                // ── نوار بالا: دکمه برگشت + تغییر زبان ──
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // دکمه برگشت
                      IconButton(
                        onPressed: () => context.go(AppRoutes.languageSelection),
                        icon: Icon(
                          Icons.arrow_back,
                          color: isDark ? Colors.white : AppColors.navy,
                        ),
                      ),

                      // دکمه تغییر زبان
                      _LanguageChip(isDark: isDark),
                    ],
                  ),
                ),

                // ── لوگو ──
                Image.asset(
                  'assets/logos/BakhtarTravelLogo-.png',
                  width: 140,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 12),

                // ── کارت فرم ──
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkSurface.withOpacity(0.95)
                            : Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // عنوان
                            Text(
                              'Welcome Back',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Login to your account to continue',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                color: isDark
                                    ? Colors.white.withOpacity(0.5)
                                    : AppColors.lightTextSecond,
                              ),
                            ),

                            const SizedBox(height: 24),

                            // ── فیلد ایمیل / شماره ──
                            _InputField(
                              controller: _emailCtrl,
                              hint: 'Email or Phone',
                              prefixIcon: Icons.person_outline,
                              isDark: isDark,
                              keyboardType: TextInputType.emailAddress,
                              validator: (v) {
                                if (v == null || v.isEmpty) {
                                  return 'ایمیل یا شماره الزامی است';
                                }
                                return null;
                              },
                            ),

                            const SizedBox(height: 12),

                            // ── فیلد پسورد ──
                            _InputField(
                              controller: _passCtrl,
                              hint: 'Password',
                              prefixIcon: Icons.lock_outline,
                              isDark: isDark,
                              obscureText: _obscurePass,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePass
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: isDark
                                      ? Colors.white38
                                      : AppColors.lightTextHint,
                                  size: 20,
                                ),
                                onPressed: () => setState(
                                    () => _obscurePass = !_obscurePass),
                              ),
                              validator: (v) {
                                if (v == null || v.length < 6) {
                                  return 'پسورد باید حداقل ۶ کاراکتر باشد';
                                }
                                return null;
                              },
                            ),

                            // ── Forgot Password ──
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () =>
                                    context.go(AppRoutes.forgotPassword),
                                child: const Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 13,
                                    color: AppColors.sky,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 4),

                            // ── دکمه Login ──
                            SizedBox(
                              width: double.infinity,
                              height: 52,
                              child: ElevatedButton(
                                onPressed: isLoading ? null : _onLogin,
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
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : const Text(
                                        'Login',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            // ── یا ادامه با ──
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: isDark
                                        ? AppColors.darkBorder
                                        : AppColors.lightBorder,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12),
                                  child: Text(
                                    'or continue with',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 12,
                                      color: isDark
                                          ? Colors.white38
                                          : AppColors.lightTextSecond,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: isDark
                                        ? AppColors.darkBorder
                                        : AppColors.lightBorder,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // ── دکمه‌های Google و Apple ──
                            Row(
                              children: [
                                Expanded(
                                  child: _SocialButton(
                                    label: 'Google',
                                    iconPath: 'assets/icons/ic_google.png',
                                    isDark: isDark,
                                    onTap: _onGoogle,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _SocialButton(
                                    label: 'Apple',
                                    iconPath: 'assets/icons/ic_apple.png',
                                    isDark: isDark,
                                    onTap: _onApple,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // ── ثبت‌نام ──
                            Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "Don't have an account? ",
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      color: isDark
                                          ? Colors.white54
                                          : AppColors.lightTextSecond,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () =>
                                        context.go(AppRoutes.register),
                                    child: const Text(
                                      'Register',
                                      style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.sky,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── ویجت Input Field ──────────────────────────────────────
class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData prefixIcon;
  final bool isDark;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    required this.isDark,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        color: isDark ? Colors.white : AppColors.navy,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          color: isDark ? Colors.white38 : AppColors.lightTextHint,
        ),
        prefixIcon: Icon(
          prefixIcon,
          color: isDark ? Colors.white38 : AppColors.lightTextHint,
          size: 20,
        ),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : AppColors.lightInputFill,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// ── ویجت دکمه Social (Google / Apple) ────────────────────
class _SocialButton extends StatelessWidget {
  final String label;
  final String iconPath;
  final bool isDark;
  final VoidCallback onTap;

  const _SocialButton({
    required this.label,
    required this.iconPath,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface2 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(iconPath, width: 20, height: 20,
                errorBuilder: (_, __, ___) => Icon(
                      label == 'Google' ? Icons.g_mobiledata : Icons.apple,
                      size: 22,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white : AppColors.navy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── ویجت chip تغییر زبان ─────────────────────────────────
class _LanguageChip extends StatelessWidget {
  final bool isDark;
  const _LanguageChip({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(AppRoutes.languageSelection),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.darkSurface.withOpacity(0.8)
              : Colors.white.withOpacity(0.85),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language,
                size: 16,
                color: isDark ? Colors.white70 : AppColors.navy),
            const SizedBox(width: 4),
            Text(
              'English',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.white70 : AppColors.navy,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down,
                size: 16,
                color: isDark ? Colors.white54 : AppColors.lightTextSecond),
          ],
        ),
      ),
    );
  }
}
