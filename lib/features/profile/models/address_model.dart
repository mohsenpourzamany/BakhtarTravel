import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AddressModel {
  final String id;
  final String label;       // Home / Office / Dubai Hotel / Parents Home
  final String fullAddress;
  final bool isDefault;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const AddressModel({
    required this.id,
    required this.label,
    required this.fullAddress,
    this.isDefault = false,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}

final List<AddressModel> mockAddresses = [
  const AddressModel(
    id: 'addr1',
    label: 'Home',
    fullAddress: 'House 12, Street 4, Kart-e-Se, Kabul, Afghanistan',
    isDefault: true,
    icon: Icons.home,
    iconColor: AppColors.blue,
    iconBg: AppColors.infoBg,
  ),
  const AddressModel(
    id: 'addr2',
    label: 'Office',
    fullAddress: 'Afghan Wireless Building, 4th Floor, Shahr-e-Naw, Kabul, Afghanistan',
    icon: Icons.work,
    iconColor: Color(0xFF6B5DD3),
    iconBg: Color(0x1A6B5DD3),
  ),
  const AddressModel(
    id: 'addr3',
    label: 'Dubai Hotel',
    fullAddress: 'Atlantis The Palm, Crescent Road, Palm Jumeirah, Dubai, UAE',
    icon: Icons.apartment,
    iconColor: AppColors.success,
    iconBg: AppColors.successBg,
  ),
  const AddressModel(
    id: 'addr4',
    label: 'Parents Home',
    fullAddress: 'Street 10, House 45, Kandahar, Afghanistan',
    icon: Icons.apartment,
    iconColor: AppColors.goldDark,
    iconBg: AppColors.warningBg,
  ),
];
