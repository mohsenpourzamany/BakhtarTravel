import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';
import '../models/notification_model.dart';

final notifFilterProvider = StateProvider<int>((ref) => 0); // 0=All,1=Bookings,2=Offers,3=Alerts

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final filter = ref.watch(notifFilterProvider);

    final filtered = filter == 0
        ? mockNotifications
        : mockNotifications.where((n) {
            switch (filter) {
              case 1:
                return n.category == NotificationCategory.booking;
              case 2:
                return n.category == NotificationCategory.offer;
              case 3:
                return n.category == NotificationCategory.alert;
              default:
                return true;
            }
          }).toList();

    // گروه‌بندی بر اساس روز، با حفظ ترتیب
    final groups = <String, List<NotificationModel>>{};
    for (final n in filtered) {
      groups.putIfAbsent(n.dayGroup, () => []).add(n);
    }

    final bookingsCount =
        mockNotifications.where((n) => n.category == NotificationCategory.booking).length;
    final offersCount =
        mockNotifications.where((n) => n.category == NotificationCategory.offer).length;
    final alertsCount =
        mockNotifications.where((n) => n.category == NotificationCategory.alert).length;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: Row(
                children: [
                  Expanded(
                    child: Image.asset('assets/logos/BakhtarTravelLogo-.png',
                        height: 34, fit: BoxFit.contain, alignment: Alignment.centerLeft),
                  ),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(Icons.notifications_outlined,
                          size: 22, color: isDark ? Colors.white : AppColors.navy),
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
                          child: const Text('3',
                              style: TextStyle(fontSize: 8, color: Colors.white, fontWeight: FontWeight.w700)),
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
                  Text('Notifications',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Stay updated with your bookings and offers',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _FilterTab(
                        label: 'All (${mockNotifications.length})',
                        isActive: filter == 0,
                        isDark: isDark,
                        onTap: () => ref.read(notifFilterProvider.notifier).state = 0),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FilterTab(
                        label: 'Bookings ($bookingsCount)',
                        isActive: filter == 1,
                        isDark: isDark,
                        onTap: () => ref.read(notifFilterProvider.notifier).state = 1),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FilterTab(
                        label: 'Offers ($offersCount)',
                        isActive: filter == 2,
                        isDark: isDark,
                        onTap: () => ref.read(notifFilterProvider.notifier).state = 2),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _FilterTab(
                        label: 'Alerts ($alertsCount)',
                        isActive: filter == 3,
                        isDark: isDark,
                        onTap: () => ref.read(notifFilterProvider.notifier).state = 3),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: groups.entries.expand((entry) {
                    return [
                      Text(entry.key,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : AppColors.navy,
                          )),
                      const SizedBox(height: 8),
                      ...entry.value.map((n) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _NotificationCard(notification: n, isDark: isDark),
                          )),
                      const SizedBox(height: 8),
                    ];
                  }).toList(),
                ),
              ),
            ),

            // ── نوار پایین ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.delete_sweep_outlined,
                          size: 15, color: isDark ? AppColors.sky : AppColors.blue),
                      const SizedBox(width: 4),
                      Text('Mark all as read',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.sky : AppColors.blue,
                          )),
                    ],
                  ),
                  InkWell(
                    onTap: () => context.push(AppRoutes.settings),
                    child: Row(
                      children: [
                        Icon(Icons.settings_outlined,
                            size: 15, color: isDark ? AppColors.sky : AppColors.blue),
                        const SizedBox(width: 4),
                        Text('Notification Settings',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.sky : AppColors.blue,
                            )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MainBottomNav(
        activeTab: 'bookings',
        isDark: isDark,
        tabs: const ['home', 'flights', 'hotels', 'tours', 'transfer', 'bookings', 'profile'],
      ),
    );
  }
}

class _FilterTab extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _FilterTab({required this.label, required this.isActive, required this.isDark, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? AppColors.blue : (isDark ? AppColors.darkSurface : Colors.white),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: isActive ? AppColors.blue : (isDark ? AppColors.darkBorder : AppColors.lightBorder)),
        ),
        child: Text(label,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
              color: isActive ? Colors.white : (isDark ? Colors.white70 : AppColors.lightTextSecond),
            )),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationModel notification;
  final bool isDark;

  const _NotificationCard({required this.notification, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (notification.isUnread)
            Padding(
              padding: const EdgeInsets.only(top: 6, right: 6),
              child: Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
              ),
            )
          else
            const SizedBox(width: 12),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDark ? notification.iconColor.withOpacity(0.18) : notification.iconBg,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(notification.icon, color: notification.iconColor, size: 20),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification.title,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : AppColors.navy,
                    )),
                Text(notification.body,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      height: 1.4,
                      color: isDark ? Colors.white60 : AppColors.lightTextSecond,
                    )),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Icon(Icons.access_time,
                        size: 11, color: isDark ? Colors.white24 : AppColors.lightTextHint),
                    const SizedBox(width: 3),
                    Text(notification.timeAgo,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 9.5,
                          color: isDark ? Colors.white38 : AppColors.lightTextHint,
                        )),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 17, color: isDark ? Colors.white24 : AppColors.lightTextHint),
        ],
      ),
    );
  }
}
