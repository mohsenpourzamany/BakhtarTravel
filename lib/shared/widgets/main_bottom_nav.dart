import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_colors.dart';

/// نوار پایین مشترک — در صفحاتی که این نسخه گسترده طراحی شده استفاده می‌شه.
/// activeTab: 'home' | 'flights' | 'hotels' | 'tours' | 'visa' | 'transfer' | 'bookings' | 'profile'
/// showVisa: بعضی صفحات (مثل Transfer/Bookings/Favorites) به‌جای Visa از Transfer/Bookings استفاده می‌کنن
class MainBottomNav extends StatelessWidget {
  final String activeTab;
  final bool isDark;
  final List<String> tabs;

  const MainBottomNav({
    super.key,
    required this.activeTab,
    required this.isDark,
    this.tabs = const ['home', 'flights', 'hotels', 'tours', 'visa', 'profile'],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : Colors.white,
        border: Border(
            top: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: tabs.map((tab) => _buildItem(context, tab)).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, String tab) {
    switch (tab) {
      case 'home':
        return _Item(
            icon: Icons.home_rounded,
            label: 'Home',
            isActive: activeTab == 'home',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.home));
      case 'flights':
        return _Item(
            icon: Icons.flight_outlined,
            label: 'Flights',
            isActive: activeTab == 'flights',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.flightSearch));
      case 'hotels':
        return _Item(
            icon: Icons.apartment_outlined,
            label: 'Hotels',
            isActive: activeTab == 'hotels',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.hotelSearch));
      case 'tours':
        return _Item(
            icon: Icons.explore_outlined,
            label: 'Tours',
            isActive: activeTab == 'tours',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.toursList));
      case 'visa':
        return _Item(
            icon: Icons.badge_outlined,
            label: 'Visa',
            isActive: activeTab == 'visa',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.visaServices));
      case 'transfer':
        return _Item(
            icon: Icons.directions_car_outlined,
            label: 'Transfer',
            isActive: activeTab == 'transfer',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.airportTransfer));
      case 'bookings':
        return _Item(
            icon: Icons.bookmark_outline,
            label: 'Bookings',
            isActive: activeTab == 'bookings',
            isDark: isDark,
            onTap: () => context.go(AppRoutes.myBookings));
      case 'profile':
        return _Item(
            icon: Icons.person_outline,
            label: 'Profile',
            isActive: activeTab == 'profile',
            isDark: isDark,
            onTap: () => context.push(AppRoutes.profile));
      default:
        return const SizedBox.shrink();
    }
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isDark;
  final VoidCallback onTap;

  const _Item({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.blue : (isDark ? Colors.white38 : AppColors.lightTextHint);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 21),
            const SizedBox(height: 3),
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 9.5,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: color,
                )),
          ],
        ),
      ),
    );
  }
}
