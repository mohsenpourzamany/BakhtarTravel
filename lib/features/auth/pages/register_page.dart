import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

final registerLoadingProvider = StateProvider<bool>((ref) => false);

// ── لیست ساده کد کشورها — می‌تونی بعداً کامل‌ترش کنی ──────
class _CountryCode {
  final String flag;
  final String dial;
  final String iso;
  const _CountryCode(this.flag, this.dial, this.iso);
}

const List<_CountryCode> _countryCodes = [
  _CountryCode('🇦🇪', '+971', 'AE'),
  _CountryCode('🇦🇫', '+93', 'AF'),
  _CountryCode('🇮🇷', '+98', 'IR'),
  _CountryCode('🇸🇦', '+966', 'SA'),
  _CountryCode('🇬🇧', '+44', 'GB'),
  _CountryCode('🇷🇺', '+7', 'RU'),
  _CountryCode('🇮🇳', '+91', 'IN'),
];

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _agreedToTerms = true; // طبق طراحی، از پیش تیک خورده
  _CountryCode _selectedCountry = _countryCodes[1]; // +93 پیش‌فرض طبق طراحی

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreedToTerms) {
      _showError('لطفاً قوانین و مقررات را تایید کنید');
      return;
    }

    ref.read(registerLoadingProvider.notifier).state = true;
    final fullPhone = '${_selectedCountry.dial}${_phoneCtrl.text.trim()}';

    try {
      final res = await Supabase.instance.client.auth.signUp(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
        data: {'full_name': _nameCtrl.text.trim(), 'phone': fullPhone},
      );

      if (res.user != null && mounted) {
        // ── فعلاً به‌جای OTP پیامکی (که هنوز Twilio وصل نیست) ──
        // از تایید ایمیل استفاده می‌کنیم. وقتی Twilio وصل شد
        // می‌تونیم این خط رو با مسیر OTP جایگزین کنیم:
        // context.go('${AppRoutes.otp}?phone=${Uri.encodeComponent(fullPhone)}');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'ثبت‌نام موفق بود! لطفاً ایمیل خود را برای تایید حساب چک کنید.',
              style: TextStyle(fontFamily: 'Vazirmatn'),
            ),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );

        // کمی صبر می‌کنیم تا کاربر پیام رو ببینه، بعد به Login می‌ریم
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) context.go(AppRoutes.login);
      }
    } on AuthException catch (e) {
      if (mounted) _showError(e.message);
    } catch (_) {
      if (mounted) _showError('خطایی رخ داد. دوباره تلاش کنید.');
    } finally {
      if (mounted) ref.read(registerLoadingProvider.notifier).state = false;
    }
  }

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

  // ── باز کردن انتخاب کد کشور ────────────────────────────
  void _showCountryPicker(bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: _countryCodes.map((c) {
          return ListTile(
            leading: Text(c.flag, style: const TextStyle(fontSize: 22)),
            title: Text(c.dial,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  color: isDark ? Colors.white : AppColors.navy,
                  fontWeight: FontWeight.w500,
                )),
            onTap: () {
              setState(() => _selectedCountry = c);
              Navigator.pop(context);
            },
          );
        }).toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isLoading = ref.watch(registerLoadingProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: Stack(
        children: [
          // ── بک‌گراند مسجد/کوه — فقط نیمه پایین صفحه، مثل طراحی ──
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
                height: 280,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── نوار بالا: برگشت + زبان ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: Icon(Icons.arrow_back,
                            color: isDark ? Colors.white : AppColors.navy),
                      ),
                      _LanguageChip(isDark: isDark),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // ── لوگو ──
                  Center(
                    child: Image.asset(
                      'assets/logos/BakhtarTravelLogo-.png',
                      width: 140,
                      fit: BoxFit.contain,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── عنوان ──
                  Center(
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Center(
                    child: Text(
                      'Sign up to get started',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        color: isDark
                            ? Colors.white.withOpacity(0.55)
                            : AppColors.lightTextSecond,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _Field(
                          controller: _nameCtrl,
                          hint: 'Full Name',
                          icon: Icons.person_outline,
                          isDark: isDark,
                          validator: (v) =>
                              (v == null || v.isEmpty) ? 'نام الزامی است' : null,
                        ),
                        const SizedBox(height: 12),

                        _Field(
                          controller: _emailCtrl,
                          hint: 'Email Address',
                          icon: Icons.email_outlined,
                          isDark: isDark,
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) {
                            if (v == null || !v.contains('@')) {
                              return 'ایمیل معتبر وارد کنید';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        // ── شماره موبایل با کد کشور ──
                        _PhoneField(
                          controller: _phoneCtrl,
                          isDark: isDark,
                          country: _selectedCountry,
                          onTapCountry: () => _showCountryPicker(isDark),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'شماره موبایل الزامی است'
                              : null,
                        ),
                        const SizedBox(height: 12),

                        _Field(
                          controller: _passCtrl,
                          hint: 'Password',
                          icon: Icons.lock_outline,
                          isDark: isDark,
                          obscureText: _obscurePass,
                          suffix: IconButton(
                            icon: Icon(
                              _obscurePass
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 20,
                              color: isDark ? Colors.white38 : AppColors.lightTextHint,
                            ),
                            onPressed: () =>
                                setState(() => _obscurePass = !_obscurePass),
                          ),
                          validator: (v) {
                            if (v == null || v.length < 6) {
                              return 'پسورد باید حداقل ۶ کاراکتر باشد';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        _Field(
                          controller: _confirmCtrl,
                          hint: 'Confirm Password',
                          icon: Icons.lock_outline,
                          isDark: isDark,
                          obscureText: _obscureConfirm,
                          suffix: IconButton(
                            icon: Icon(
                              _obscureConfirm
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: 20,
                              color: isDark ? Colors.white38 : AppColors.lightTextHint,
                            ),
                            onPressed: () => setState(
                                () => _obscureConfirm = !_obscureConfirm),
                          ),
                          validator: (v) {
                            if (v != _passCtrl.text) {
                              return 'پسوردها یکسان نیستند';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        // ── چک‌باکس قوانین ──
                        Row(
                          children: [
                            SizedBox(
                              width: 22,
                              height: 22,
                              child: Checkbox(
                                value: _agreedToTerms,
                                onChanged: (v) =>
                                    setState(() => _agreedToTerms = v ?? false),
                                activeColor: AppColors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 12,
                                    color: isDark
                                        ? Colors.white60
                                        : AppColors.lightTextSecond,
                                  ),
                                  children: [
                                    const TextSpan(text: 'I agree to the '),
                                    TextSpan(
                                      text: 'Terms & Conditions',
                                      style: const TextStyle(
                                        color: AppColors.sky,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () => context.push(AppRoutes.terms),
                                    ),
                                    const TextSpan(text: ' and '),
                                    TextSpan(
                                      text: 'Privacy Policy',
                                      style: const TextStyle(
                                        color: AppColors.sky,
                                        fontWeight: FontWeight.w500,
                                      ),
                                      recognizer: TapGestureRecognizer()..onTap = () {},
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // ── دکمه Create Account ──
                        SizedBox(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed: isLoading ? null : _onRegister,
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
                                    'Create Account',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // ── or continue with ──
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
                                        : AppColors.lightBorder)),
                          ],
                        ),

                        const SizedBox(height: 14),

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

                        const SizedBox(height: 18),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account? ',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                color: isDark
                                    ? Colors.white54
                                    : AppColors.lightTextSecond,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => context.go(AppRoutes.login),
                              child: const Text(
                                'Login',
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
                      ],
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

// ── فیلد متن ساده ────────────────────────────────────────
class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isDark;
  final bool obscureText;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _Field({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.isDark,
    this.obscureText = false,
    this.suffix,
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
        prefixIcon: Icon(icon,
            size: 20, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        suffixIcon: suffix,
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// ── فیلد شماره موبایل با dropdown کد کشور ────────────────
class _PhoneField extends StatelessWidget {
  final TextEditingController controller;
  final bool isDark;
  final _CountryCode country;
  final VoidCallback onTapCountry;
  final String? Function(String?)? validator;

  const _PhoneField({
    required this.controller,
    required this.isDark,
    required this.country,
    required this.onTapCountry,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.phone,
      validator: validator,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 14,
        color: isDark ? Colors.white : AppColors.navy,
      ),
      decoration: InputDecoration(
        hintText: 'Phone Number',
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          color: isDark ? Colors.white38 : AppColors.lightTextHint,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: InkWell(
            onTap: onTapCountry,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(width: 8),
                Icon(Icons.phone_outlined,
                    size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                const SizedBox(width: 8),
                Text(country.flag, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 4),
                Text(
                  country.dial,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white : AppColors.navy,
                  ),
                ),
                Icon(Icons.keyboard_arrow_down,
                    size: 16, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 1,
                  height: 20,
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                ),
              ],
            ),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}

// ── دکمه Social ──────────────────────────────────────────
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

// ── چیپ زبان بالای صفحه ───────────────────────────────────
class _LanguageChip extends StatelessWidget {
  final bool isDark;
  const _LanguageChip({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(AppRoutes.languageSelection),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.language, size: 16, color: isDark ? Colors.white70 : AppColors.navy),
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
                size: 16, color: isDark ? Colors.white54 : AppColors.lightTextSecond),
          ],
        ),
      ),
    );
  }
}
