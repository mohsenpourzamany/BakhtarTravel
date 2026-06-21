import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/theme/app_colors.dart';

/// آواتار قابل‌کلیک با آیکون دوربین — انتخاب عکس از گالری/دوربین،
/// آپلود به Supabase Storage (باکت 'avatars')، و ذخیره URL در user_metadata.
///
/// نکته مهم برای راه‌اندازی Supabase:
/// باید یک باکت Storage عمومی به اسم 'avatars' در پروژه Supabase بسازی
/// (Storage → New bucket → نام: avatars → Public bucket: روشن).
class AvatarPicker extends StatefulWidget {
  final double radius;
  final VoidCallback? onUploaded; // برای رفرش کردن صفحه‌ای که این ویجت توشه

  const AvatarPicker({super.key, this.radius = 32, this.onUploaded});

  @override
  State<AvatarPicker> createState() => _AvatarPickerState();
}

class _AvatarPickerState extends State<AvatarPicker> {
  bool _isUploading = false;

  String? get _avatarUrl {
    final user = Supabase.instance.client.auth.currentUser;
    return user?.userMetadata?['avatar_url'] as String?;
  }

  Future<void> _showPickerSheet() async {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Text('Update Profile Photo',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : AppColors.navy,
                  )),
              const SizedBox(height: 14),
              _SheetOption(
                icon: Icons.photo_library_outlined,
                label: 'Choose from Gallery',
                isDark: isDark,
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickAndUpload(ImageSource.gallery);
                },
              ),
              const SizedBox(height: 8),
              _SheetOption(
                icon: Icons.camera_alt_outlined,
                label: 'Take a Photo',
                isDark: isDark,
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickAndUpload(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickAndUpload(ImageSource source) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: source,
      maxWidth: 800,
      maxHeight: 800,
      imageQuality: 85,
    );
    if (picked == null) return;

    setState(() => _isUploading = true);

    try {
      final user = Supabase.instance.client.auth.currentUser;
      if (user == null) throw Exception('کاربر لاگین نکرده');

      final file = File(picked.path);
      final fileExt = picked.path.split('.').last;
      final fileName = '${user.id}_${DateTime.now().millisecondsSinceEpoch}.$fileExt';
      final storagePath = fileName;

      // ── آپلود به باکت 'avatars' در Supabase Storage ──
      await Supabase.instance.client.storage.from('avatars').upload(
            storagePath,
            file,
            fileOptions: const FileOptions(upsert: true),
          );

      // ── گرفتن URL عمومی عکس ──
      final publicUrl =
          Supabase.instance.client.storage.from('avatars').getPublicUrl(storagePath);

      // ── ذخیره URL در user_metadata ──
      await Supabase.instance.client.auth.updateUser(
        UserAttributes(data: {'avatar_url': publicUrl}),
      );

      if (mounted) {
        setState(() => _isUploading = false);
        widget.onUploaded?.call();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile photo updated', style: TextStyle(fontFamily: 'Poppins')),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isUploading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Failed to upload photo. Please try again.',
                style: TextStyle(fontFamily: 'Poppins')),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final avatarUrl = _avatarUrl;

    return Stack(
      children: [
        CircleAvatar(
          radius: widget.radius,
          backgroundColor: AppColors.blue.withOpacity(0.15),
          backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
          child: avatarUrl == null
              ? Icon(Icons.person, size: widget.radius, color: AppColors.blue)
              : null,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: _isUploading ? null : _showPickerSheet,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: widget.radius * 0.75,
              height: widget.radius * 0.75,
              decoration: const BoxDecoration(color: AppColors.blue, shape: BoxShape.circle),
              child: _isUploading
                  ? const Padding(
                      padding: EdgeInsets.all(4),
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Icon(Icons.camera_alt, size: widget.radius * 0.4, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}

class _SheetOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  const _SheetOption({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface2 : AppColors.lightInputFill,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: isDark ? AppColors.sky : AppColors.blue),
            const SizedBox(width: 12),
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : AppColors.navy,
                )),
          ],
        ),
      ),
    );
  }
}
