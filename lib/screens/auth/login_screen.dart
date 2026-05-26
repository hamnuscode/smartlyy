import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/teal_button.dart';

class LoginScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onDone;

  const LoginScreen({super.key, required this.onBack, required this.onDone});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  int _step = 0;
  final _emailCtrl = TextEditingController(text: 'hamza@email.com');
  final List<int> _otp = [];
  final List<int> _pin = [];

  static const _titles = ['Log In', 'Verify Code', 'Enter Passcode'];
  static const _subs = [
    'Enter your email address',
    'Code sent to your email',
    'Enter your 4-digit PIN',
  ];

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  void _back() {
    if (_step == 0) {
      widget.onBack();
    } else {
      setState(() {
        _step--;
        _otp.clear();
        _pin.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Unified header — same on all steps
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, topPad, 16, 0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _back,
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 16, color: AppColors.grey2),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Image.asset('assets/images/Logo2.png', height: 72, fit: BoxFit.contain),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title + subtitle — same position across all steps
                  Text(
                    _titles[_step],
                    style: GoogleFonts.dmSans(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.6),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _subs[_step],
                    style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3),
                  ),
                  const SizedBox(height: 24),

                  // Step-specific content
                  if (_step == 0) _buildEmailStep(),
                  if (_step == 1) _buildOtpStep(),
                  if (_step == 2) _buildPasscodeStep(),
                ],
              ),
            ),
          ),

          if (_step == 0)
            _bottomBar(TealButton(
              text: 'Continue',
              onTap: () => setState(() { _step = 1; _otp.clear(); }),
            )),
        ],
      ),
    );
  }

  Widget _buildEmailStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('EMAIL ADDRESS'),
        const SizedBox(height: 6),
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          style: GoogleFonts.dmSans(fontSize: 15, color: AppColors.black),
          decoration: InputDecoration(
            hintText: 'you@example.com',
            hintStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4),
            prefixIcon: const Icon(Icons.email_outlined, size: 18, color: AppColors.grey3),
            filled: true,
            fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
        const SizedBox(height: 24),
        Row(children: [
          Expanded(child: Container(height: 1, color: AppColors.grey5)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('or', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
          ),
          Expanded(child: Container(height: 1, color: AppColors.grey5)),
        ]),
        const SizedBox(height: 16),
        _socialBtn(Icons.phone_android_rounded, 'Continue with Phone'),
        const SizedBox(height: 10),
        _socialBtn(Icons.apple_rounded, 'Continue with Apple ID'),
        const SizedBox(height: 20),
        Center(
          child: GestureDetector(
            child: Text('Forgot passcode?', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.teal, fontWeight: FontWeight.w600)),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2, height: 1.5),
            children: [
              const TextSpan(text: 'Enter the 6-digit code sent to '),
              TextSpan(text: _emailCtrl.text, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.black)),
            ],
          ),
        ),
        const SizedBox(height: 24),
        _buildDigitDots(_otp, 6),
        const SizedBox(height: 28),
        _buildNumPad(_otp, 6, () {
          if (_otp.length == 6) {
            setState(() { _step = 2; _pin.clear(); });
          }
        }),
        const SizedBox(height: 20),
        Center(
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3),
              children: [
                const TextSpan(text: 'Resend in '),
                TextSpan(text: '0:45', style: GoogleFonts.dmSans(color: AppColors.teal, fontWeight: FontWeight.w700, fontSize: 12)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasscodeStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Welcome back,', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
        const SizedBox(height: 2),
        Text('Hamza Qureshi', style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.black)),
        const SizedBox(height: 28),
        _buildDigitDots(_pin, 4),
        const SizedBox(height: 28),
        _buildNumPad(_pin, 4, widget.onDone),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => setState(() { _step = 0; _otp.clear(); _pin.clear(); }),
          child: Text('Not you? Switch account', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }

  Widget _buildDigitDots(List<int> digits, int total) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final filled = i < digits.length;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 14, height: 14,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled ? AppColors.teal : Colors.transparent,
            border: Border.all(color: filled ? AppColors.teal : AppColors.grey4, width: 1.5),
          ),
        );
      }),
    );
  }

  Widget _buildNumPad(List<int> digits, int maxLen, VoidCallback onDone) {
    final keys = ['1','2','3','4','5','6','7','8','9','','0','⌫'];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 2.2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: keys.map((k) {
        if (k.isEmpty) return const SizedBox();
        final isDel = k == '⌫';
        return GestureDetector(
          onTap: () => setState(() {
            if (isDel) {
              if (digits.isNotEmpty) digits.removeLast();
            } else if (digits.length < maxLen) {
              digits.add(int.parse(k));
              if (digits.length == maxLen) {
                Future.delayed(const Duration(milliseconds: 120), onDone);
              }
            }
          }),
          child: Container(
            decoration: BoxDecoration(
              color: isDel ? AppColors.grey6 : AppColors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.grey5),
            ),
            alignment: Alignment.center,
            child: isDel
                ? const Icon(Icons.backspace_outlined, size: 18, color: AppColors.grey2)
                : Text(k, style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.black)),
          ),
        );
      }).toList(),
    );
  }

  Widget _label(String t) => Text(t, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.4));

  Widget _socialBtn(IconData icon, String label) {
    return GestureDetector(
      onTap: () => setState(() { _step = 1; _otp.clear(); }),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.grey6,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.grey5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: AppColors.grey1),
            const SizedBox(width: 8),
            Text(label, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.grey1)),
          ],
        ),
      ),
    );
  }

  Widget _bottomBar(Widget child) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey5)),
      ),
      child: child,
    );
  }
}
