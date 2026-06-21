import 'package:bakhtartravel/core/router/app_router.dart';
import 'package:bakhtartravel/core/theme/app_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// ─── Provider برای تم (light/dark) ────────────────────────
final themeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── راه‌اندازی easy_localization ──
  await EasyLocalization.ensureInitialized();

  // ── راه‌اندازی Supabase — پروژه BakhtarTravel ──
  await Supabase.initialize(
    url: 'https://pfyzmfebaqnzihsryflp.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBmeXptZmViYXFuemloc3J5ZmxwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODE4NTgyNzksImV4cCI6MjA5NzQzNDI3OX0.s572ww2tf9spCgkGGrRjz996-2yZ3DptjcV-fGQ8j8Q',
  );

  runApp(
    ProviderScope(
      child: EasyLocalization(
        // ۶ زبان پشتیبانی شده
        supportedLocales: const [
          Locale('fa', 'IR'), // فارسی
          Locale('en', 'US'), // انگلیسی
          Locale('ar', 'AE'), // عربی
          Locale('ur', 'PK'), // اردو
          Locale('hi', 'IN'), // هندی
          Locale('ru', 'RU'), // روسی
        ],
        path: 'assets/translations', // مسیر فایل‌های ترجمه
        fallbackLocale: const Locale('en', 'US'), // fallback به انگلیسی
        startLocale: const Locale('fa', 'IR'), // شروع با فارسی
        child: const BakhtarApp(),
      ),
    ),
  );
}

class BakhtarApp extends ConsumerWidget {
  const BakhtarApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Bakhtar Travel',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      routerConfig: router,
    );
  }
}
