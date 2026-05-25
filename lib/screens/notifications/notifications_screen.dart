import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/bottom_nav_bar.dart';

class NotificationsScreen extends StatefulWidget {
  final Function(String) onNav;
  const NotificationsScreen({super.key, required this.onNav});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _read = <int>{};

  static const List<Map<String, dynamic>> _notifs = [
    {'icon': 'transfer', 'title': 'Transfer Confirmed',         'body': '£200 sent to Ali Khan successfully.',                'time': '2 hours ago',  'type': 'transfer', 'bg': Color(0xFFF0FDF4)},
    {'icon': 'rate',     'title': 'Rate Alert: GBP/PKR',        'body': 'Your tracked rate hit Rs 362. Lock it in now.',      'time': '3 hours ago',  'type': 'alert',    'bg': Color(0xFFFFFBEB)},
    {'icon': 'kyc',      'title': 'KYC Approved',               'body': 'Identity verified. All features are unlocked.',      'time': 'Yesterday',    'type': 'kyc',      'bg': Color(0xFFF0FDF4)},
    {'icon': 'security', 'title': 'New Device Login',           'body': 'Chrome on Mac signed in. Not you? Act now.',         'time': '2 days ago',   'type': 'security', 'bg': Color(0xFFFFF7ED)},
    {'icon': 'statement','title': 'Monthly Statement Ready',    'body': 'Your April statement is available.',                 'time': '1 week ago',   'type': 'statement','bg': Color(0xFFF8FAFF)},
    {'icon': 'profit',   'title': 'Shariah Profit Credited',    'body': 'Rs 677 profit credited to your PKR wallet.',         'time': '1 week ago',   'type': 'profit',   'bg': Color(0xFFFFFBEB)},
    {'icon': 'receive',  'title': 'Money Received',             'body': '\$500 received from Bilal Ahmed.',                   'time': '10 days ago',  'type': 'transfer', 'bg': Color(0xFFF0FDF4)},
    {'icon': 'account',  'title': 'Freelancer Account Active',  'body': 'USD routing + IBAN are now active.',                 'time': '2 weeks ago',  'type': 'account',  'bg': Color(0xFFF0FDF4)},
    {'icon': 'warning',  'title': 'Unusual Activity',           'body': 'Large transfer from new location. Please verify.',   'time': '3 weeks ago',  'type': 'security', 'bg': Color(0xFFFFF7ED)},
  ];

  static IconData _notifIcon(String key) {
    const map = {
      'transfer': Icons.arrow_upward_rounded,
      'receive':  Icons.arrow_downward_rounded,
      'rate':     Icons.show_chart_rounded,
      'kyc':      Icons.verified_user_outlined,
      'security': Icons.lock_outline_rounded,
      'statement':Icons.description_outlined,
      'profit':   Icons.trending_up_rounded,
      'account':  Icons.account_circle_outlined,
      'warning':  Icons.warning_amber_outlined,
    };
    return map[key] ?? Icons.notifications_outlined;
  }

  static Color _notifColor(String type) {
    const map = {
      'transfer': AppColors.green,
      'alert':    AppColors.amber,
      'kyc':      AppColors.green,
      'security': AppColors.amber,
      'statement':AppColors.teal,
      'profit':   AppColors.gold,
      'account':  AppColors.teal,
    };
    return map[type] ?? AppColors.teal;
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final unread = _notifs.length - _read.length;

    return Scaffold(
      backgroundColor: AppColors.grey6,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(20, top + 10, 20, 12),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => widget.onNav('home'),
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: AppColors.grey2),
                  ),
                ),
                const SizedBox(width: 10),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Notifications', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.4)),
                  if (unread > 0)
                    Text('$unread unread', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                ]),
                const Spacer(),
                if (unread > 0)
                  GestureDetector(
                    onTap: () => setState(() => _read.addAll(List.generate(_notifs.length, (i) => i))),
                    child: Text('Mark all read', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
                  ),
              ],
            ),
          ),

          Expanded(
            child: _notifs.isEmpty
                ? Center(child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.grey6, shape: BoxShape.circle), child: const Icon(Icons.notifications_outlined, size: 36, color: AppColors.grey3)),
                      const SizedBox(height: 12),
                      Text('All caught up!', style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.black)),
                      Text('No new notifications', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
                    ],
                  ))
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                    itemCount: _notifs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final n = _notifs[i];
                      final isRead = _read.contains(i);
                      return GestureDetector(
                        onTap: () => setState(() => _read.add(i)),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: isRead ? AppColors.white : (n['bg'] as Color),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: isRead ? Colors.transparent : (n['bg'] as Color).withOpacity(0.6),
                              width: 1.5,
                            ),
                            boxShadow: isRead ? null : AppColors.shadow,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40, height: 40,
                                decoration: BoxDecoration(
                                  color: (n['bg'] as Color),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Icon(_notifIcon(n['icon'] as String), size: 18, color: _notifColor(n['type'] as String)),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(n['title']!, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: isRead ? FontWeight.w600 : FontWeight.w800, color: AppColors.black)),
                                        ),
                                        if (!isRead)
                                          Container(
                                            width: 8, height: 8,
                                            decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.teal),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    Text(n['body']!, style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey2, height: 1.4)),
                                    const SizedBox(height: 4),
                                    Text(n['time']!, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey4)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          BottomNavBar(active: NavTab.home, onChanged: (t) => widget.onNav(t.name)),
        ],
      ),
    );
  }
}
