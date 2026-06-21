import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/theme/app_colors.dart';

class EditPersonalInfoPage extends StatefulWidget {
  const EditPersonalInfoPage({super.key});

  @override
  State<EditPersonalInfoPage> createState() => _EditPersonalInfoPageState();
}

class _EditPersonalInfoPageState extends State<EditPersonalInfoPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _dobCtrl;

  String _gender = 'Male';
  String _nationality = 'Afghan';
  String _language = 'English';

  bool _isSaving = false;

  static const _genders = ['Male', 'Female', 'Other'];
  // ── لیست کوتاه ملیت‌های رایج؛ می‌تونی بعداً کامل‌ترش کنی ──
  static const _nationalities = [
    'Afghan', 'Iranian', 'Emirati', 'Saudi', 'Turkish', 'Pakistani',
    'Indian', 'British', 'American', 'Other'
  ];
  static const _languages = ['English', 'Persian', 'Arabic', 'Turkish', 'Russian', 'Urdu'];

  @override
  void initState() {
    super.initState();
    final user = Supabase.instance.client.auth.currentUser;
    final meta = user?.userMetadata ?? {};

    _nameCtrl = TextEditingController(text: (meta['full_name'] as String?) ?? '');
    _phoneCtrl = TextEditingController(text: (meta['phone'] as String?) ?? '');
    _dobCtrl = TextEditingController(text: (meta['date_of_birth'] as String?) ?? '12 Jan 1995');
    _gender = (meta['gender'] as String?) ?? 'Male';
    _nationality = (meta['nationality'] as String?) ?? 'Afghan';
    _language = (meta['preferred_language'] as String?) ?? 'English';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  Future<void> _onSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      // ── ذخیره در user_metadata روی Supabase ──
      await Supabase.instance.client.auth.updateUser(
        UserAttributes(
          data: {
            'full_name': _nameCtrl.text.trim(),
            'phone': _phoneCtrl.text.trim(),
            'date_of_birth': _dobCtrl.text.trim(),
            'gender': _gender,
            'nationality': _nationality,
            'preferred_language': _language,
          },
        ),
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Information updated successfully',
                style: TextStyle(fontFamily: 'Poppins')),
            backgroundColor: AppColors.success,
            behavior: SnackBarBehavior.floating,
          ),
        );
        // برگشت به صفحه قبل با true تا اونجا بفهمه باید رفرش بشه
        context.pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Failed to update. Please try again.',
                style: TextStyle(fontFamily: 'Poppins')),
            backgroundColor: AppColors.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1995, 1, 12),
      firstDate: DateTime(1930),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      _dobCtrl.text = '${picked.day} ${months[picked.month - 1]} ${picked.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = Supabase.instance.client.auth.currentUser;
    final email = user?.email ?? '';

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            // ── هدر ──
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
                  const SizedBox(width: 40),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Edit Information',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  Text('Update your personal details',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color: isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _FieldLabel(text: 'Full Name', isDark: isDark),
                      _TextField(
                        controller: _nameCtrl,
                        icon: Icons.person_outline,
                        isDark: isDark,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'نام نمی‌تواند خالی باشد' : null,
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Email Address', isDark: isDark),
                      _TextField(
                        controller: TextEditingController(text: email),
                        icon: Icons.email_outlined,
                        isDark: isDark,
                        enabled: false, // ایمیل از طریق این فرم تغییر نمی‌کنه (نیاز به تایید جدا داره)
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Phone Number', isDark: isDark),
                      _TextField(
                        controller: _phoneCtrl,
                        icon: Icons.phone_outlined,
                        isDark: isDark,
                        keyboardType: TextInputType.phone,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'شماره موبایل الزامی است' : null,
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Date of Birth', isDark: isDark),
                      InkWell(
                        onTap: _pickDate,
                        child: AbsorbPointer(
                          child: _TextField(
                            controller: _dobCtrl,
                            icon: Icons.calendar_today_outlined,
                            isDark: isDark,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Gender', isDark: isDark),
                      _DropdownField(
                        value: _gender,
                        items: _genders,
                        icon: Icons.wc_outlined,
                        isDark: isDark,
                        onChanged: (v) => setState(() => _gender = v!),
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Nationality', isDark: isDark),
                      _DropdownField(
                        value: _nationality,
                        items: _nationalities,
                        icon: Icons.badge_outlined,
                        isDark: isDark,
                        onChanged: (v) => setState(() => _nationality = v!),
                      ),
                      const SizedBox(height: 14),

                      _FieldLabel(text: 'Language', isDark: isDark),
                      _DropdownField(
                        value: _language,
                        items: _languages,
                        icon: Icons.language,
                        isDark: isDark,
                        onChanged: (v) => setState(() => _language = v!),
                      ),

                      const SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _isSaving ? null : _onSave,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          child: _isSaving
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2.5),
                                )
                              : const Text('Save Changes',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w600,
                                  )),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String text;
  final bool isDark;
  const _FieldLabel({required this.text, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white70 : AppColors.navy,
          )),
    );
  }
}

class _TextField extends StatelessWidget {
  final TextEditingController controller;
  final IconData icon;
  final bool isDark;
  final bool enabled;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const _TextField({
    required this.controller,
    required this.icon,
    required this.isDark,
    this.enabled = true,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 13,
        color: enabled
            ? (isDark ? Colors.white : AppColors.navy)
            : (isDark ? Colors.white38 : AppColors.lightTextHint),
      ),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
        filled: true,
        fillColor: enabled
            ? (isDark ? AppColors.darkInputFill : Colors.white)
            : (isDark ? AppColors.darkSurface2 : AppColors.lightInputFill),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String value;
  final List<String> items;
  final IconData icon;
  final bool isDark;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
    required this.value,
    required this.items,
    required this.icon,
    required this.isDark,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkInputFill : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down,
              size: 18, color: isDark ? Colors.white38 : AppColors.lightTextHint),
          dropdownColor: isDark ? AppColors.darkSurface : Colors.white,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 13,
            color: isDark ? Colors.white : AppColors.navy,
          ),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Row(
                      children: [
                        Icon(icon, size: 17, color: isDark ? Colors.white38 : AppColors.lightTextHint),
                        const SizedBox(width: 10),
                        Text(e),
                      ],
                    ),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
