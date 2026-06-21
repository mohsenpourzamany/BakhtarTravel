import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/main_bottom_nav.dart';

class _ChatMessage {
  final String text;
  final bool isMe;
  final String time;
  final bool isTyping;

  const _ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
    this.isTyping = false,
  });
}

const List<_ChatMessage> _mockMessages = [
  _ChatMessage(
    text:
        'Hello! 👋\nWelcome to Bakhtar Travel Support. How can we help you today?',
    isMe: false,
    time: '10:30 AM',
  ),
  _ChatMessage(
    text: 'I need help with my booking.',
    isMe: true,
    time: '10:31 AM',
  ),
  _ChatMessage(
    text:
        'Sure! I\'d be happy to help you with your booking. Could you please share your booking reference or email address?',
    isMe: false,
    time: '10:31 AM',
  ),
  _ChatMessage(
    text: 'My booking reference is BK-48291.',
    isMe: true,
    time: '10:32 AM',
  ),
  _ChatMessage(
    text: 'Thank you! Let me check that for you. Please allow me a moment.',
    isMe: false,
    time: '',
    isTyping: true,
  ),
];

class SupportChatPage extends StatefulWidget {
  const SupportChatPage({super.key});

  @override
  State<SupportChatPage> createState() => _SupportChatPageState();
}

class _SupportChatPageState extends State<SupportChatPage> {
  final _messageCtrl = TextEditingController();

  static const _quickOptions = [
    ('Manage Booking', Icons.assignment_outlined),
    ('Change Flight', Icons.flight_outlined),
    ('Refund Request', Icons.replay_circle_filled_outlined),
    ('Baggage Info', Icons.luggage_outlined),
    ('Travel Documents', Icons.description_outlined),
    ('Other Inquiries', Icons.help_outline),
  ];

  @override
  void dispose() {
    _messageCtrl.dispose();
    super.dispose();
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
                  Icon(Icons.more_vert,
                      color: isDark ? Colors.white : AppColors.navy),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Support Chat',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : AppColors.navy,
                      )),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                            color: AppColors.success, shape: BoxShape.circle),
                      ),
                      const SizedBox(width: 5),
                      Text('Online',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.success,
                          )),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text("We're here to help! How can we assist you today?",
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11.5,
                        color:
                            isDark ? Colors.white54 : AppColors.lightTextSecond,
                      )),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkSurface2
                              : AppColors.lightInputFill,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('Today',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 10.5,
                              color: isDark
                                  ? Colors.white54
                                  : AppColors.lightTextSecond,
                            )),
                      ),
                    ),
                    const SizedBox(height: 14),
                    ..._mockMessages.map((m) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _ChatBubble(message: m, isDark: isDark),
                        )),
                    const SizedBox(height: 10),
                    Text('Quick Options',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : AppColors.navy,
                        )),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _quickOptions.map((opt) {
                        return _QuickOptionChip(
                          label: opt.$1,
                          icon: opt.$2,
                          isDark: isDark,
                          onTap: () => showComingSoon(context, opt.$1),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // ── نوار ورودی پیام ──
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 4),
                      decoration: BoxDecoration(
                        color: isDark ? AppColors.darkSurface : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: isDark
                                ? AppColors.darkBorder
                                : AppColors.lightBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.attach_file,
                              size: 18,
                              color: isDark
                                  ? Colors.white38
                                  : AppColors.lightTextHint),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _messageCtrl,
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 13,
                                color: isDark ? Colors.white : AppColors.navy,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Type your message...',
                                hintStyle: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 13,
                                  color: isDark
                                      ? Colors.white38
                                      : AppColors.lightTextHint,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding:
                                    const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () {
                      // ── فعلاً ارسال واقعی پیاده نشده؛ بعداً به chat backend وصل می‌شه ──
                      _messageCtrl.clear();
                    },
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                          color: AppColors.blue, shape: BoxShape.circle),
                      child:
                          const Icon(Icons.send, color: Colors.white, size: 18),
                    ),
                  ),
                ],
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

  showComingSoon(BuildContext context, String $1) {}
}

// ── ویجت‌های کمکی ─────────────────────────────────────────

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;
  final bool isDark;

  const _ChatBubble({required this.message, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!message.isMe) ...[
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.blue.withOpacity(0.15),
            child: const Icon(Icons.support_agent,
                size: 14, color: AppColors.blue),
          ),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: message.isMe
                  ? AppColors.blue
                  : (isDark ? AppColors.darkSurface : Colors.white),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(14),
                topRight: const Radius.circular(14),
                bottomLeft: Radius.circular(message.isMe ? 14 : 2),
                bottomRight: Radius.circular(message.isMe ? 2 : 14),
              ),
              border: message.isMe
                  ? null
                  : Border.all(
                      color: isDark
                          ? AppColors.darkBorder
                          : AppColors.lightBorder),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (message.isTyping)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Text(message.text,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 12.5,
                              height: 1.4,
                              color: isDark ? Colors.white70 : AppColors.navy,
                            )),
                      ),
                    ],
                  )
                else
                  Text(message.text,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12.5,
                        height: 1.4,
                        color: message.isMe
                            ? Colors.white
                            : (isDark ? Colors.white70 : AppColors.navy),
                      )),
                if (message.isTyping) ...[
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(
                      3,
                      (i) => Padding(
                        padding: const EdgeInsets.only(right: 3),
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isDark
                                ? Colors.white38
                                : AppColors.lightTextHint,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ),
                ] else
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(message.time,
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 9,
                              color: message.isMe
                                  ? Colors.white70
                                  : (isDark
                                      ? Colors.white38
                                      : AppColors.lightTextHint),
                            )),
                        if (message.isMe) ...[
                          const SizedBox(width: 3),
                          const Icon(Icons.done_all,
                              size: 12, color: Colors.white70),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _QuickOptionChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isDark;
  final VoidCallback onTap;

  const _QuickOptionChip({
    required this.label,
    required this.icon,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon,
                size: 14, color: isDark ? AppColors.sky : AppColors.blue),
            const SizedBox(width: 6),
            Text(label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: isDark ? Colors.white70 : AppColors.navy,
                )),
          ],
        ),
      ),
    );
  }
}
