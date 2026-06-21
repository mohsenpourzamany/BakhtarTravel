import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

enum NotificationCategory { booking, offer, alert }

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String timeAgo;
  final String dayGroup; // Today / Yesterday / Earlier
  final NotificationCategory category;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final bool isUnread;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.timeAgo,
    required this.dayGroup,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.isUnread = false,
  });
}

final List<NotificationModel> mockNotifications = [
  NotificationModel(
    id: 'n1',
    title: 'Flight Reminder',
    body: 'Your flight from DXB to IST is in 24 hours.',
    timeAgo: '2 hours ago',
    dayGroup: 'Today',
    category: NotificationCategory.alert,
    icon: Icons.flight_outlined,
    iconColor: AppColors.blue,
    iconBg: AppColors.infoBg,
    isUnread: true,
  ),
  NotificationModel(
    id: 'n2',
    title: 'Booking Confirmed',
    body: 'Your booking at Ramada by Wyndham Dubai is confirmed.',
    timeAgo: '5 hours ago',
    dayGroup: 'Today',
    category: NotificationCategory.booking,
    icon: Icons.work_outline,
    iconColor: AppColors.success,
    iconBg: AppColors.successBg,
    isUnread: true,
  ),
  NotificationModel(
    id: 'n3',
    title: 'Special Offer',
    body: 'Get 20% off on your next hotel booking.',
    timeAgo: '1 day ago',
    dayGroup: 'Today',
    category: NotificationCategory.offer,
    icon: Icons.local_offer_outlined,
    iconColor: AppColors.gold,
    iconBg: AppColors.warningBg,
    isUnread: true,
  ),
  NotificationModel(
    id: 'n4',
    title: 'Transfer Reminder',
    body: 'Your airport transfer is scheduled for 22 May 2025, 10:30 AM.',
    timeAgo: '1 day ago',
    dayGroup: 'Yesterday',
    category: NotificationCategory.alert,
    icon: Icons.directions_car_outlined,
    iconColor: Color(0xFF9C6FE4),
    iconBg: Color(0x1A9C6FE4),
  ),
  NotificationModel(
    id: 'n5',
    title: 'Visa Update',
    body: 'Your visa application status has been updated.',
    timeAgo: '1 day ago',
    dayGroup: 'Yesterday',
    category: NotificationCategory.alert,
    icon: Icons.badge_outlined,
    iconColor: AppColors.error,
    iconBg: AppColors.errorBg,
  ),
  NotificationModel(
    id: 'n6',
    title: 'Price Alert',
    body: 'The price for your selected tour has dropped.',
    timeAgo: '2 days ago',
    dayGroup: 'Earlier',
    category: NotificationCategory.alert,
    icon: Icons.notifications_active_outlined,
    iconColor: AppColors.blue,
    iconBg: AppColors.infoBg,
  ),
];
