import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  // ── کنترل انیمیشن لوگو ──
  late final AnimationController _ctrl;
  late final Animation<double> _fadeAnim;
  late final Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    // انیمیشن: fade + scale لوگو در ۸۰۰ms
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);

    _scaleAnim = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack),
    );

    // شروع انیمیشن
    _ctrl.forward();

    // بعد از ۲.۵ ثانیه برو به صفحه بعدی
    Future.delayed(const Duration(milliseconds: 2500), _navigate);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  /// تصمیم می‌گیریم کجا بریم:
  /// - اگه زبان انتخاب نشده → Language Selection
  /// - در غیر این صورت → همیشه Home (چه لاگین باشه چه نباشه — Guest Mode)
  ///   لاگین فقط زمانی خواسته می‌شه که کاربر بخواد خرید/رزرو انجام بده
  Future<void> _navigate() async {
    if (!mounted) return;
    final prefs = await SharedPreferences.getInstance();
    final hasLanguage = prefs.getString('selected_language') != null;

    if (!mounted) return;
    if (!hasLanguage) {
      context.go(AppRoutes.languageSelection);
    } else {
      context.go(AppRoutes.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // ── ۱. بک‌گراند تصویر (light یا dark) ──
          Image.asset(
            isDark
                ? 'assets/images/BackgroundDarkBakhtar.png'
                : 'assets/images/BackgroundLightBakhtar.png',
            fit: BoxFit.cover,
          ),

          // ── ۲. محتوای اصلی ──
          SafeArea(
            child: Column(
              children: [
                // فضای بالا — لوگو وسط صفحه قرار بگیره
                const Spacer(flex: 2),

                // لوگو با انیمیشن fade + scale
                FadeTransition(
                  opacity: _fadeAnim,
                  child: ScaleTransition(
                    scale: _scaleAnim,
                    child: Image.asset(
                      'assets/logos/BakhtarTravelLogo-.png',
                      width: 220,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const Spacer(flex: 3),

                // ── Loading indicator ──
                _LoadingIndicator(isDark: isDark),

                const SizedBox(height: 16),

                // ── Tagline ──
                Text(
                  'سفر آسان، تجربه‌ای متفاوت',
                  style: TextStyle(
                    fontFamily: 'Vazirmatn',
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: isDark
                        ? Colors.white.withOpacity(0.85)
                        : AppColors.navy.withOpacity(0.75),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── ویجت loading indicator (خط کوتاه متحرک) ──────────────
class _LoadingIndicator extends StatefulWidget {
  final bool isDark;
  const _LoadingIndicator({required this.isDark});

  @override
  State<_LoadingIndicator> createState() => _LoadingIndicatorState();
}

class _LoadingIndicatorState extends State<_LoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..forward(); // از ۰ تا ۱ در ۲ ثانیه

    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      height: 4,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) => ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: _anim.value,
            backgroundColor: widget.isDark
                ? Colors.white.withOpacity(0.15)
                : AppColors.navy.withOpacity(0.15),
            valueColor: AlwaysStoppedAnimation<Color>(
              widget.isDark ? AppColors.gold : AppColors.blue,
            ),
            minHeight: 4,
          ),
        ),
      ),
    );
  }
}
