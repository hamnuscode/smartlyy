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
                            // Icon logo in white rounded container
                            Container(
                              width: 180,
                              height: 180,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(44),
                                boxShadow: [
                                  BoxShadow(color: Colors.black.withOpacity(0.35), blurRadius: 40, offset: const Offset(0, 14)),
                                  BoxShadow(color: const Color(0xFFE53E3E).withOpacity(0.2), blurRadius: 60, offset: const Offset(0, 10), spreadRadius: -4),
                                ],
                              ),
                              clipBehavior: Clip.hardEdge,
                              child: Transform.scale(
                                scale: 1.65,
                                child: Image.asset('assets/images/IconLogo.png', fit: BoxFit.contain),
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'smartlyy',
                              style: GoogleFonts.dmSans(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: AppColors.white,
                                letterSpacing: -1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Tagline: SEND | RECEIVE | SPEND (only SPEND in red)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _tagWord('SEND', red: false),
                                _tagDivider(),
                                _tagWord('RECEIVE', red: false),
                                _tagDivider(),
                                _tagWord('SPEND', red: true),
                              ],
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

  Widget _tagWord(String text, {required bool red}) => Text(
    text,
    style: GoogleFonts.dmSans(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: red ? const Color(0xFFE53E3E) : Colors.white.withOpacity(0.85),
      letterSpacing: 1.2,
    ),
  );

  Widget _tagDivider() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Text('|', style: GoogleFonts.dmSans(fontSize: 13, color: Colors.white.withOpacity(0.35), fontWeight: FontWeight.w300)),
  );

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
