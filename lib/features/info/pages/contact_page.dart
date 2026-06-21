import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _onSend() {
    // ── فعلاً فقط پیام تایید نشون می‌ده؛ بعداً به یه جدول Supabase یا ایمیل وصل می‌شه ──
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Your message has been sent!',
            style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
    _nameCtrl.clear();
    _emailCtrl.clear();
    _phoneCtrl.clear();
    _messageCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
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
                    icon: Icon(Icons.arrow_back,
                        color: isDark ? Colors.white : AppColors.navy),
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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact Us',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    Text("We're here to help! Get in touch with us.",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.5,
                          color: isDark
                              ? Colors.white54
                              : AppColors.lightTextSecond,
                        )),

                    const SizedBox(height: 14),

                    // ── فرم پیام ──
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Send Us a Message',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.navy,
                              )),
                          const SizedBox(height: 12),
                          _FormField(
                              controller: _nameCtrl,
                              hint: 'Full Name',
                              icon: Icons.person_outline,
                              isDark: isDark),
                          const SizedBox(height: 10),
                          _FormField(
                              controller: _emailCtrl,
                              hint: 'Email Address',
                              icon: Icons.email_outlined,
                              isDark: isDark,
                              keyboardType: TextInputType.emailAddress),
                          const SizedBox(height: 10),
                          _FormField(
                              controller: _phoneCtrl,
                              hint: 'Phone Number',
                              icon: Icons.phone_outlined,
                              isDark: isDark,
                              keyboardType: TextInputType.phone),
                          const SizedBox(height: 10),
                          _FormField(
                              controller: _messageCtrl,
                              hint: 'Your Message',
                              icon: Icons.chat_bubble_outline,
                              isDark: isDark,
                              maxLines: 4),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton.icon(
                              onPressed: _onSend,
                              icon: const Icon(Icons.send_outlined,
                                  size: 16, color: Colors.white),
                              label: const Text('Send Message',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  )),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.blue,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    Text('Contact Information',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 8),

                    _InfoGroup(isDark: isDark, items: [
                      _InfoItem(
                          icon: Icons.phone_outlined,
                          label: 'Phone',
                          value: '+971 50 123 4567',
                          onTap: () => _launchUri(context,
                              Uri(scheme: 'tel', path: '+971501234567'))),
                      _InfoItem(
                          icon: Icons.email_outlined,
                          label: 'Email',
                          value: 'info@bakhtartravel.com',
                          onTap: () => _launchUri(
                              context,
                              Uri(
                                  scheme: 'mailto',
                                  path: 'info@bakhtartravel.com'))),
                      _InfoItem(
                          icon: Icons.location_on_outlined,
                          label: 'Address',
                          value:
                              'Office 1203, 12th Floor, The Tower Plaza Hotel, Sheikh Zayed Road, Dubai, UAE',
                          onTap: () => showComingSoon(context, 'Map View')),
                      _InfoItem(
                          icon: Icons.access_time,
                          label: 'Working Hours',
                          value:
                              'Saturday – Thursday: 9:00 AM – 6:00 PM\nFriday: Closed',
                          onTap: null), // اطلاعاتی، نیازی به کلیک نداره
                    ]),

                    const SizedBox(height: 18),

                    Text('Follow Us',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Expanded(
                            child: _SocialBtn(
                                icon: Icons.facebook,
                                color: const Color(0xFF1877F2),
                                isDark: isDark,
                                onTap: () => _launchUri(
                                    context,
                                    Uri.parse(
                                        'https://facebook.com/bakhtartravel')))),
                        const SizedBox(width: 10),
                        Expanded(
                            child: _SocialBtn(
                                icon: Icons.camera_alt_outlined,
                                color: const Color(0xFFE1306C),
                                isDark: isDark,
                                onTap: () => _launchUri(
                                    context,
                                    Uri.parse(
                                        'https://instagram.com/bakhtartravel')))),
                        const SizedBox(width: 10),
                        Expanded(
                            child: _SocialBtn(
                                icon: Icons.chat,
                                color: const Color(0xFF25D366),
                                isDark: isDark,
                                onTap: () => _launchUri(context,
                                    Uri.parse('https://wa.me/971501234567')))),
                        const SizedBox(width: 10),
                        Expanded(
                            child: _SocialBtn(
                                icon: Icons.business_center,
                                color: const Color(0xFF0A66C2),
                                isDark: isDark,
                                onTap: () => _launchUri(
                                    context,
                                    Uri.parse(
                                        'https://linkedin.com/company/bakhtartravel')))),
                      ],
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
        tabs: const [
          'home',
          'flights',
          'hotels',
          'tours',
          'transfer',
          'bookings',
          'profile'
        ],
      ),
    );
  }

  showComingSoon(BuildContext context, String s) {}
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _FormField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool isDark;
  final TextInputType? keyboardType;
  final int maxLines;

  const _FormField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.isDark,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 13,
        color: isDark ? Colors.white : AppColors.navy,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          color: isDark ? Colors.white38 : AppColors.lightTextHint,
        ),
        prefixIcon: Padding(
          padding: EdgeInsets.only(bottom: maxLines > 1 ? 60 : 0),
          child: Icon(icon,
              size: 17,
              color: isDark ? Colors.white38 : AppColors.lightTextHint),
        ),
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : AppColors.lightInputFill,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.blue, width: 1.5),
        ),
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });
}

class _InfoGroup extends StatelessWidget {
  final bool isDark;
  final List<_InfoItem> items;

  const _InfoGroup({required this.isDark, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Column(
        children: items.asMap().entries.map((entry) {
          final isLast = entry.key == items.length - 1;
          final item = entry.value;
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(item.icon,
                          size: 18,
                          color: isDark ? AppColors.sky : AppColors.blue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.label,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.5,
                                  color: isDark
                                      ? Colors.white38
                                      : AppColors.lightTextHint,
                                )),
                            Text(item.value,
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  height: 1.4,
                                  color: isDark ? Colors.white : AppColors.navy,
                                )),
                          ],
                        ),
                      ),
                      Icon(Icons.chevron_right,
                          size: 17,
                          color: isDark
                              ? Colors.white24
                              : AppColors.lightTextHint),
                    ],
                  ),
                ),
              ),
              if (!isLast)
                Divider(
                    height: 1,
                    indent: 14,
                    endIndent: 14,
                    color:
                        isDark ? AppColors.darkBorder : AppColors.lightBorder),
            ],
          );
        }).toList(),
      ),
    );
  }
}

/// باز کردن لینک خارجی (تماس، ایمیل، شبکه اجتماعی) — در صورت شکست، پیام خطا نشون می‌ده
Future<void> _launchUri(BuildContext context, Uri uri) async {
  try {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open this link',
              style: TextStyle(fontFamily: 'Poppins')),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open this link',
              style: TextStyle(fontFamily: 'Poppins')),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isDark;
  final VoidCallback onTap;

  const _SocialBtn({
    required this.icon,
    required this.color,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}
