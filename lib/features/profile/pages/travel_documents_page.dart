import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/travel_document_model.dart';

final docFilterProvider = StateProvider<int>((ref) => 0); // 0=All

class TravelDocumentsPage extends ConsumerWidget {
  const TravelDocumentsPage({super.key});

  static const _filters = ['All Documents', 'Passport', 'Visa', 'Tickets', 'Other'];
  static const _filterIcons = [
    Icons.folder_outlined,
    Icons.badge_outlined,
    Icons.add_card_outlined,
    Icons.flight_outlined,
    Icons.more_horiz,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filter = ref.watch(docFilterProvider);

    final filtered = filter == 0
        ? mockDocuments
        : mockDocuments.where((d) {
            switch (filter) {
              case 1:
                return d.type == DocumentType.passport;
              case 2:
                return d.type == DocumentType.visa;
              case 3:
                return d.type == DocumentType.ticket || d.type == DocumentType.voucher;
              case 4:
                return d.type == DocumentType.other;
              default:
                return true;
            }
          }).toList();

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
                  Text('Travel Documents',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Manage your travel documents and view details',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 50,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 18),
                itemBuilder: (context, i) {
                  final isActive = filter == i;
                  final color = isActive
                      ? AppColors.blue
                      : (isDark ? Colors.white38 : AppColors.lightTextSecond);
                  return InkWell(
                    onTap: () => ref.read(docFilterProvider.notifier).state = i,
                    child: Column(
                      children: [
                        Icon(_filterIcons[i], size: 17, color: color),
                        const SizedBox(height: 3),
                        Text(_filters[i],
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: color,
                            )),
                        const SizedBox(height: 6),
                        Container(height: 2, width: 50, color: isActive ? AppColors.blue : Colors.transparent),
                      ],
                    ),
                  );
                },
              ),
            ),
            Divider(height: 1, color: isDark ? AppColors.darkBorder : AppColors.lightBorder),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  children: [
                    ...filtered.map((doc) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _DocumentCard(doc: doc, isDark: isDark),
                        )),

                    const SizedBox(height: 4),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add, size: 18, color: Colors.white),
                        label: const Text('Add New Document',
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

class _DocumentCard extends StatelessWidget {
  final TravelDocumentModel doc;
  final bool isDark;

  const _DocumentCard({required this.doc, required this.isDark});

  Color get _cardColor {
    switch (doc.type) {
      case DocumentType.passport:
        return AppColors.navy;
      case DocumentType.visa:
        return AppColors.success;
      case DocumentType.ticket:
        return AppColors.blue;
      case DocumentType.voucher:
        return AppColors.goldDark;
      case DocumentType.other:
        return AppColors.lightTextSecond;
    }
  }

  IconData get _cardIcon {
    switch (doc.type) {
      case DocumentType.passport:
        return Icons.public;
      case DocumentType.visa:
        return Icons.public;
      case DocumentType.ticket:
        return Icons.flight;
      case DocumentType.voucher:
        return Icons.apartment;
      case DocumentType.other:
        return Icons.description;
    }
  }

  Color get _statusColor {
    switch (doc.status) {
      case DocumentStatus.valid:
        return AppColors.success;
      case DocumentStatus.upcoming:
        return AppColors.blue;
      case DocumentStatus.expired:
        return AppColors.error;
    }
  }

  String get _statusLabel {
    switch (doc.status) {
      case DocumentStatus.valid:
        return 'Valid';
      case DocumentStatus.upcoming:
        return 'Upcoming';
      case DocumentStatus.expired:
        return 'Expired';
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _cardColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(doc.badgeCode,
                      maxLines: 2,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      )),
                  Icon(_cardIcon, size: 16, color: Colors.white70),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(doc.title,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : AppColors.navy,
                            )),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: _statusColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(_statusLabel,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                              color: _statusColor,
                            )),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),

                  if (doc.number.isNotEmpty)
                    Text(doc.number,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),
                  if (doc.holderName != null)
                    Text(doc.holderName!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),
                  if (doc.route != null)
                    Text(doc.route!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),
                  if (doc.subInfo != null)
                    Text(doc.subInfo!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),
                  if (doc.linkedName != null)
                    Text(doc.linkedName!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.sky : AppColors.blue,
                        )),
                  if (doc.location != null)
                    Text(doc.location!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),
                  if (doc.dateRange != null)
                    Text(doc.dateRange!,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10.5,
                          color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                        )),

                  if (doc.expiryDate.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text('${doc.expiryLabel}  ${doc.expiryDate}',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                        )),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 17, color: isDark ? Colors.white24 : AppColors.lightTextHint),
          ],
        ),
      ),
    );
  }
}
