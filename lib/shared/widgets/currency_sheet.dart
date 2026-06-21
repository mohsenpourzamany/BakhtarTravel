import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../features/profile/models/currency_model.dart';

// ── ارز انتخاب‌شده فعلی — در کل اپ قابل دسترسیه ──
final selectedCurrencyProvider = StateProvider<CurrencyModel>(
  (ref) => supportedCurrencies.first, // پیش‌فرض: USD
);

/// نمایش bottom sheet انتخاب ارز.
/// مثال استفاده: `showCurrencySheet(context, ref);`
void showCurrencySheet(BuildContext context, WidgetRef ref) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) => _CurrencySheetContent(isDark: isDark),
  );
}

class _CurrencySheetContent extends ConsumerWidget {
  final bool isDark;
  const _CurrencySheetContent({required this.isDark});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCurrencyProvider);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── دستگیره بالا ──
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),

            Text('Select Currency',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.navy,
                )),
            const SizedBox(height: 2),
            Text('Choose your preferred currency for prices',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5,
                  color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                )),

            const SizedBox(height: 14),

            Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
                borderRadius: BorderRadius.circular(14),
              ),
              constraints: const BoxConstraints(maxHeight: 360),
              child: ListView.separated(
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(vertical: 4),
                itemCount: supportedCurrencies.length,
                separatorBuilder: (_, __) => Divider(
                    height: 1,
                    indent: 14,
                    endIndent: 14,
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
                itemBuilder: (context, i) {
                  final currency = supportedCurrencies[i];
                  final isSelected = currency.code == selected.code;
                  return InkWell(
                    onTap: () {
                      ref.read(selectedCurrencyProvider.notifier).state = currency;
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          Text(currency.flag, style: const TextStyle(fontSize: 20)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${currency.code} — ${currency.symbol}',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : AppColors.navy,
                                    )),
                                Text(currency.name,
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 11,
                                      color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                                    )),
                              ],
                            ),
                          ),
                          if (isSelected)
                            const Icon(Icons.check_circle, color: AppColors.blue, size: 20)
                          else
                            Icon(Icons.circle_outlined,
                                size: 20, color: isDark ? Colors.white24 : AppColors.lightBorder),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
