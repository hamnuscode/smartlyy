import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/bottom_nav_bar.dart';

class ProfileScreen extends StatefulWidget {
  final Function(String) onNav;
  const ProfileScreen({super.key, required this.onNav});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notifPush = true;
  bool _notifEmail = true;
  bool _biometric = true;
  bool _rateAlerts = true;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.grey6,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, top + 8, 16, 10),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => widget.onNav('home'),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 15, color: AppColors.grey2),
                  ),
                ),
                const SizedBox(width: 10),
                Text('Profile', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.4)),
                const Spacer(),
                Image.asset('assets/images/IconLogo.png', width: 26, height: 26, fit: BoxFit.contain),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => widget.onNav('notifications'),
                  child: Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(11)), alignment: Alignment.center, child: const Icon(Icons.notifications_outlined, size: 18, color: AppColors.grey1)),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile card
                  AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 56, height: 56,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(colors: [AppColors.teal, AppColors.tealDark]),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              alignment: Alignment.center,
                              child: Text('H', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white)),
                            ),
                            Positioned(
                              bottom: 0, right: 0,
                              child: Container(
                                width: 15, height: 15,
                                decoration: BoxDecoration(color: AppColors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Hamza Qureshi', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w900, color: AppColors.black)),
                            const SizedBox(height: 2),
                            Text('+44 7700 900 128', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                            const SizedBox(height: 5),
                            Row(children: [
                              _badge('Verified', AppColors.greenBg, AppColors.green),
                              const SizedBox(width: 5),
                              _badge('Premium', AppColors.amberBg, AppColors.amber),
                            ]),
                          ]),
                        ),
                        GestureDetector(
                          onTap: () => _showEditProfile(context),
                          child: Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(9)),
                            child: const Icon(Icons.edit_rounded, size: 15, color: AppColors.grey2),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Account level
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppColors.teal, AppColors.tealDark], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(children: [
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('ACCOUNT LEVEL', style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(0.7), letterSpacing: 0.5)),
                        const SizedBox(height: 3),
                        Text('Tier 2 · Premium', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w900, color: Colors.white)),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(value: 0.72, backgroundColor: Colors.white.withOpacity(0.2), valueColor: const AlwaysStoppedAnimation<Color>(Colors.white), minHeight: 5),
                        ),
                        const SizedBox(height: 3),
                        Text('72% to Tier 3 · Add address proof', style: GoogleFonts.dmSans(fontSize: 10, color: Colors.white.withOpacity(0.75))),
                      ])),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.emoji_events_rounded, size: 24, color: Colors.white),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 12),

                  // Quick stats
                  Row(children: [
                    _stat('Total Sent', '£12,481', AppColors.tealBg, AppColors.teal),
                    const SizedBox(width: 8),
                    _stat('Transfers', '47', AppColors.amberBg, AppColors.amber),
                    const SizedBox(width: 8),
                    _stat('Saved', '£3,200', AppColors.greenBg, AppColors.green),
                  ]),
                  const SizedBox(height: 14),

                  _sectionHeader('PERSONAL'),
                  const SizedBox(height: 6),
                  _settingsGroup([
                    _SettingItem(Icons.person_outline_rounded, 'Personal Information', 'Name, DOB, address', null, () => _showEditProfile(context)),
                    _SettingItem(Icons.email_outlined, 'Email Address', 'hamza@email.com', null, () {}),
                    _SettingItem(Icons.badge_outlined, 'Identity Documents', 'NICOP verified', null, () {}),
                    _SettingItem(Icons.account_balance_outlined, 'Linked Bank Accounts', '2 accounts', null, () {}),
                  ]),
                  const SizedBox(height: 12),

                  _sectionHeader('SECURITY'),
                  const SizedBox(height: 6),
                  _settingsGroup([
                    _SettingItem(Icons.lock_outline_rounded, 'Change Passcode', null, null, () => _showPasscode(context)),
                    _SettingItem(Icons.fingerprint_rounded, 'Biometric Login', null, Switch(value: _biometric, onChanged: (v) => setState(() => _biometric = v), activeColor: AppColors.teal, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap), null),
                    _SettingItem(Icons.devices_outlined, 'Trusted Devices', '1 device', null, () {}),
                    _SettingItem(Icons.verified_user_outlined, 'Two-Factor Auth', 'WhatsApp OTP', null, () {}),
                  ]),
                  const SizedBox(height: 12),

                  _sectionHeader('NOTIFICATIONS'),
                  const SizedBox(height: 6),
                  _settingsGroup([
                    _SettingItem(Icons.notifications_outlined, 'Push Notifications', null, Switch(value: _notifPush, onChanged: (v) => setState(() => _notifPush = v), activeColor: AppColors.teal, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap), null),
                    _SettingItem(Icons.email_outlined, 'Email Alerts', null, Switch(value: _notifEmail, onChanged: (v) => setState(() => _notifEmail = v), activeColor: AppColors.teal, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap), null),
                    _SettingItem(Icons.show_chart_rounded, 'Rate Alerts', null, Switch(value: _rateAlerts, onChanged: (v) => setState(() => _rateAlerts = v), activeColor: AppColors.teal, materialTapTargetSize: MaterialTapTargetSize.shrinkWrap), null),
                  ]),
                  const SizedBox(height: 12),

                  _sectionHeader('SUPPORT'),
                  const SizedBox(height: 6),
                  _settingsGroup([
                    _SettingItem(Icons.chat_outlined, 'Live Chat', 'Replies in ~2 min', null, () {}),
                    _SettingItem(Icons.help_outline_rounded, 'FAQ & Help Centre', null, null, () {}),
                    _SettingItem(Icons.bug_report_outlined, 'Report a Problem', null, null, () {}),
                    _SettingItem(Icons.description_outlined, 'Terms & Privacy', null, null, () {}),
                  ]),
                  const SizedBox(height: 12),

                  GestureDetector(
                    onTap: () => _showSignOut(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.redBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.red2.withOpacity(0.15)),
                      ),
                      child: Center(child: Text('Sign Out', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.red2))),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(child: Text('Smartlyy v2.4.1 · FCA Authorised', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey4))),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          BottomNavBar(active: NavTab.home, onChanged: (t) => widget.onNav(t.name)),
        ],
      ),
    );
  }

  Widget _badge(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(5)),
      child: Text(text, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
    );
  }

  Widget _stat(String label, String value, Color bg, Color fg) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          Text(value, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w900, color: fg)),
          const SizedBox(height: 1),
          Text(label, style: GoogleFonts.dmSans(fontSize: 10, color: fg.withOpacity(0.75))),
        ]),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(title, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w800, color: AppColors.grey3, letterSpacing: 0.5));
  }

  Widget _settingsGroup(List<_SettingItem> items) {
    return AppCard(
      child: Column(
        children: items.asMap().entries.map((e) {
          final item = e.value;
          final isLast = e.key == items.length - 1;
          return GestureDetector(
            onTap: item.action,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
              child: Row(children: [
                Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(9)),
                  alignment: Alignment.center,
                  child: Icon(item.icon, size: 16, color: AppColors.grey2),
                ),
                const SizedBox(width: 10),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(item.title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.black)),
                  if (item.sub != null) Text(item.sub!, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                ])),
                item.trailing ?? (item.action != null ? const Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.grey4) : const SizedBox()),
              ]),
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showEditProfile(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 16),
              Text('Edit Profile', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 14),
              _tf('Full Name', 'Hamza Qureshi'),
              const SizedBox(height: 8),
              _tf('Email', 'hamza@email.com'),
              const SizedBox(height: 8),
              _tf('Date of Birth', '14 / 03 / 1993'),
              const SizedBox(height: 8),
              _tf('Phone', '+44 7700 900 128'),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
                  child: Center(child: Text('Save Changes', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tf(String label, String value) {
    return TextField(
      controller: TextEditingController(text: value),
      style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3),
        filled: true,
        fillColor: AppColors.grey6,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  void _showPasscode(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      isScrollControlled: true,
      builder: (_) => _PasscodeSheet(onDone: () => Navigator.pop(ctx)),
    );
  }

  void _showSignOut(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: AppColors.redBg, shape: BoxShape.circle),
              child: const Icon(Icons.logout_rounded, size: 24, color: AppColors.red2),
            ),
            const SizedBox(height: 12),
            Text('Sign Out?', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 6),
            Text('You will be logged out of your account.', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
            const SizedBox(height: 20),
            Row(children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.grey5)),
                    child: Center(child: Text('Cancel', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.grey2))),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () { Navigator.pop(ctx); widget.onNav('welcome'); },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(color: AppColors.red2, borderRadius: BorderRadius.circular(14)),
                    child: Center(child: Text('Sign Out', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
                  ),
                ),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _PasscodeSheet extends StatefulWidget {
  final VoidCallback onDone;
  const _PasscodeSheet({required this.onDone});

  @override
  State<_PasscodeSheet> createState() => _PasscodeSheetState();
}

class _PasscodeSheetState extends State<_PasscodeSheet> {
  int _step = 0; // 0=current, 1=new, 2=confirm
  final List<int> _digits = [];

  static const _titles = ['Enter current PIN', 'Enter new PIN', 'Confirm new PIN'];

  void _onKey(String k) {
    setState(() {
      if (k == '⌫') {
        if (_digits.isNotEmpty) _digits.removeLast();
      } else if (_digits.length < 4) {
        _digits.add(int.parse(k));
        if (_digits.length == 4) {
          Future.delayed(const Duration(milliseconds: 150), () {
            setState(() {
              _digits.clear();
              if (_step < 2) {
                _step++;
              } else {
                widget.onDone();
              }
            });
          });
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final keys = ['1','2','3','4','5','6','7','8','9','','0','⌫'];
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Text('Change Passcode', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
          const SizedBox(height: 4),
          Text(_titles[_step], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 14, height: 14,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: i < _digits.length ? AppColors.teal : Colors.transparent,
                border: Border.all(color: i < _digits.length ? AppColors.teal : AppColors.grey4, width: 1.5),
              ),
            )),
          ),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            childAspectRatio: 2.2,
            mainAxisSpacing: 8, crossAxisSpacing: 8,
            children: keys.map((k) {
              if (k.isEmpty) return const SizedBox();
              final isDel = k == '⌫';
              return GestureDetector(
                onTap: () => _onKey(k),
                child: Container(
                  decoration: BoxDecoration(
                    color: isDel ? AppColors.grey6 : AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.grey5),
                  ),
                  alignment: Alignment.center,
                  child: isDel
                      ? const Icon(Icons.backspace_outlined, size: 18, color: AppColors.grey2)
                      : Text(k, style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.black)),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _SettingItem {
  final IconData icon;
  final String title;
  final String? sub;
  final Widget? trailing;
  final VoidCallback? action;
  const _SettingItem(this.icon, this.title, this.sub, this.trailing, this.action);
}
