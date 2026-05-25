import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/divider_label.dart';
import '../../app.dart';

class WelcomeScreen extends StatefulWidget {
  final VoidCallback onLogin;
  final VoidCallback onCreate;

  const WelcomeScreen({super.key, required this.onLogin, required this.onCreate});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    statusBarLight.value = true;
  }

  @override
  void dispose() {
    statusBarLight.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final onLogin = widget.onLogin;
    final onCreate = widget.onCreate;
    return Scaffold(
      body: Column(
        children: [
          // Hero
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(-0.6, -1),
                  end: Alignment(0.6, 1),
                  colors: [AppColors.teal, AppColors.tealDark],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(top: -40, right: -40, child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.05)))),
                  Positioned(top: 60, left: -60, child: Container(width: 160, height: 160, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.04)))),
                  SafeArea(
                    bottom: false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(28, 20, 28, 36),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'S',
                                style: GoogleFonts.dmSans(
                                  fontSize: 34,
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Smartlyy',
                              style: GoogleFonts.dmSans(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                                color: AppColors.white,
                                letterSpacing: -1,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: ['Send', '·', 'Receive', '·', 'Spend'].asMap().entries.map((e) {
                                final isDot = e.value == '·';
                                return Padding(
                                  padding: EdgeInsets.symmetric(horizontal: isDot ? 2 : 0),
                                  child: Text(
                                    e.value,
                                    style: GoogleFonts.dmSans(
                                      fontSize: 13,
                                      color: Colors.white.withOpacity(0.7),
                                      fontWeight: isDot ? FontWeight.w400 : FontWeight.w700,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Move Money Smarter.',
                              style: GoogleFonts.dmSans(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.6),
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
          ),

          // CTA panel
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 36),
            child: Column(
              children: [
                TealButton(text: 'Create Account', onTap: onCreate),
                const SizedBox(height: 12),
                TealButton(text: 'Log In', onTap: onLogin, outline: true),
                const DividerLabel(label: 'or continue with'),
                Row(
                  children: [
                    _socialBtn(null, 'Apple', Icons.apple_rounded, null, onCreate),
                    const SizedBox(width: 10),
                    _socialBtn('G', 'Google', null, const Color(0xFF4285F4), onCreate),
                    const SizedBox(width: 10),
                    _socialBtn(null, 'Phone', Icons.phone_iphone_rounded, null, onCreate),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialBtn(String? letter, String label, IconData? icon, Color? letterColor, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: AppColors.grey6,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.grey5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (letter != null)
                Text(letter, style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: letterColor ?? AppColors.grey1))
              else
                Icon(icon!, size: 20, color: AppColors.grey1),
              const SizedBox(height: 3),
              Text(label, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey2)),
            ],
          ),
        ),
      ),
    );
  }
}
