import 'package:flutter/material.dart';

/// این ویجت موقته — برای صفحاتی که هنوز طراحی نفرستادی.
/// با این، پروژه از همین الان کامل اجرا می‌شه و کرش نمی‌کنه.
/// هر وقت صفحه واقعی رو کد کردیم، این importها رو با صفحه واقعی عوض کن.
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.construction_outlined, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text('$title — به‌زودی',
                style: const TextStyle(fontFamily: 'Vazirmatn', fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
