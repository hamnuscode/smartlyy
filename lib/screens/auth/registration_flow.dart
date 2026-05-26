import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/progress_bar_widget.dart';

class RegistrationFlow extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onDone;

  const RegistrationFlow({super.key, required this.onBack, required this.onDone});

  @override
  State<RegistrationFlow> createState() => _RegistrationFlowState();
}

class _RegistrationFlowState extends State<RegistrationFlow> {
  int _step = 0;
  final _phoneCtrl = TextEditingController();
  final _nameCtrl  = TextEditingController(text: 'Hamza Qureshi');
  final _dobCtrl   = TextEditingController(text: '15 / 03 / 1995');
  final _emailCtrl = TextEditingController(text: 'hamza@email.com');

  final List<int> _otp = [];
  final List<int> _passcode = [];
  int _countdown = 59;
  Timer? _timer;

  static const _steps  = ['Phone', 'OTP', 'Details', 'Passcode', 'Email'];
  static const _titles = [
    'Your phone number',
    'Verify phone',
    'Personal details',
    'Create passcode',
    'Verify email',
  ];
  static const _subs = [
    'We\'ll send you a WhatsApp OTP',
    'Check your WhatsApp',
    'As shown on your ID document',
    'You\'ll use this to log in',
    'For statements & account recovery',
  ];

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _nameCtrl.dispose();
    _dobCtrl.dispose();
    _emailCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _countdown = 59);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (_countdown > 0) {
        setState(() => _countdown--);
      } else {
        _timer?.cancel();
      }
    });
  }

  bool get _canContinue {
    switch (_step) {
      case 0: return _phoneCtrl.text.trim().length >= 7;
      case 1: return _otp.length == 6;
      case 3: return _passcode.length == 4;
      case 4: return _otp.length == 6;
      default: return true;
    }
  }

  void _next() {
    if (!_canContinue) return;
    if (_step < _steps.length - 1) {
      setState(() {
        _step++;
        if (_step == 1 || _step == 4) {
          _otp.clear();
          _startCountdown();
        }
        if (_step == 3) _passcode.clear();
      });
    } else {
      widget.onDone();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, topPad, 16, 0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: _step > 0
                      ? () => setState(() {
                            _step--;
                            _timer?.cancel();
                            _otp.clear();
                          })
                      : widget.onBack,
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(10)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 15, color: AppColors.black),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Image.asset('assets/images/Logo2.png', height: 72),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            child: ProgressBarWidget(steps: _steps, current: _step),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_titles[_step], style: GoogleFonts.dmSans(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.black)),
                  const SizedBox(height: 4),
                  Text(_subs[_step], style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
                  const SizedBox(height: 24),
                  _buildStep(),
                ],
              ),
            ),
          ),
          BottomActionBar(
            child: TealButton(
              text: _step == _steps.length - 1 ? 'Finish Setup →' : 'Continue →',
              onTap: _canContinue ? _next : null,
              opacity: _canContinue ? 1.0 : 0.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0: return _buildPhoneStep();
      case 1: return _buildOtpStep('WhatsApp · +44 ${_phoneCtrl.text}');
      case 2: return _buildDetailsStep();
      case 3: return _buildPasscodeStep();
      case 4: return _buildEmailVerifyStep();
      default: return const SizedBox();
    }
  }

  // ── Step 0: Phone ─────────────────────────────────────────────────────────

  Widget _buildPhoneStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text('PHONE NUMBER', style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.5)),
        const SizedBox(height: 6),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
              decoration: BoxDecoration(
                color: AppColors.grey6,
                border: Border.all(color: AppColors.grey4, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Text('🇬🇧', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 5),
                Text('+44', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                const SizedBox(width: 2),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.grey3),
              ]),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _phoneCtrl,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: (_) => setState(() {}),
                style: GoogleFonts.dmSans(fontSize: 15, color: AppColors.black, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  hintText: '7700 900 291',
                  hintStyle: GoogleFonts.dmSans(fontSize: 15, color: AppColors.grey4),
                  filled: true,
                  fillColor: AppColors.grey6,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(children: [
          Expanded(child: Divider(color: AppColors.grey5, thickness: 1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text('or sign up with', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey4)),
          ),
          Expanded(child: Divider(color: AppColors.grey5, thickness: 1)),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: _socialBtn(icon: Icons.apple_rounded, label: 'Apple')),
          const SizedBox(width: 8),
          Expanded(child: _socialBtn(label: 'Google', googleStyle: true)),
          const SizedBox(width: 8),
          Expanded(child: _socialBtn(icon: Icons.mail_outline_rounded, label: 'Email')),
        ]),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.message_outlined, size: 14, color: AppColors.teal),
            const SizedBox(width: 8),
            Expanded(child: Text('Secure OTP delivered via WhatsApp.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal))),
          ]),
        ),
      ],
    );
  }

  Widget _socialBtn({IconData? icon, required String label, bool googleStyle = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.grey6,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.grey5),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        if (googleStyle)
          Text('G', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: const Color(0xFF4285F4)))
        else
          Icon(icon!, size: 20, color: AppColors.grey1),
        const SizedBox(height: 2),
        Text(label, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey2)),
      ]),
    );
  }

  // ── Step 1 / Step 4 shared: OTP ───────────────────────────────────────────

  Widget _buildOtpStep(String target) {
    return Column(
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2, height: 1.5),
            children: [
              const TextSpan(text: 'Enter the 6-digit code sent via\n'),
              TextSpan(text: target, style: GoogleFonts.dmSans(fontWeight: FontWeight.w700, color: AppColors.black, fontSize: 13)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _otpBoxes(),
        const SizedBox(height: 18),
        _numpad(
          onDigit: (d) {
            if (_otp.length < 6) {
              setState(() {
                _otp.add(d);
                if (_otp.length == 6) Future.delayed(const Duration(milliseconds: 180), _next);
              });
            }
          },
          onBack: () { if (_otp.isNotEmpty) setState(() => _otp.removeLast()); },
        ),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: _countdown == 0
              ? () { setState(() { _otp.clear(); }); _startCountdown(); }
              : null,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3),
              children: [
                const TextSpan(text: 'Resend code '),
                TextSpan(
                  text: _countdown > 0 ? 'in 0:${_countdown.toString().padLeft(2, '0')}' : 'now',
                  style: GoogleFonts.dmSans(
                    color: _countdown == 0 ? AppColors.teal : AppColors.grey3,
                    fontWeight: _countdown == 0 ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _otpBoxes() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(6, (i) {
        final filled = i < _otp.length;
        final isCursor = i == _otp.length && _otp.length < 6;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          width: 44, height: 50,
          decoration: BoxDecoration(
            color: filled ? AppColors.tealBg : AppColors.grey6,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: filled ? AppColors.teal : (isCursor ? AppColors.teal : AppColors.grey4),
              width: 1.5,
            ),
          ),
          alignment: Alignment.center,
          child: filled
              ? Text(_otp[i].toString(), style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.teal))
              : (isCursor ? Container(width: 2, height: 20, color: AppColors.teal) : null),
        );
      }),
    );
  }

  // ── Step 2: Details ───────────────────────────────────────────────────────

  Widget _buildDetailsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _field('FULL LEGAL NAME', _nameCtrl, 'As on your passport / CNIC'),
        const SizedBox(height: 10),
        _field('DATE OF BIRTH', _dobCtrl, 'DD / MM / YYYY', isDate: true),
        const SizedBox(height: 10),
        _field('EMAIL ADDRESS', _emailCtrl, 'your@email.com'),
        const SizedBox(height: 10),
        _field('REFERRAL CODE', null, 'Optional — enter a friend\'s code'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded, size: 14, color: AppColors.teal),
            const SizedBox(width: 8),
            Expanded(child: Text('Must be 18+. Name must match ID document exactly.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal))),
          ]),
        ),
      ],
    );
  }

  Widget _field(String label, TextEditingController? ctrl, String hint, {bool isDate = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.5)),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          keyboardType: isDate ? TextInputType.datetime : TextInputType.text,
          style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey4),
            filled: true,
            fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }

  // ── Step 3: Passcode ──────────────────────────────────────────────────────

  Widget _buildPasscodeStep() {
    return Column(
      children: [
        Text('Create a 4-digit passcode', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2)),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(4, (i) {
            final filled = i < _passcode.length;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              width: 18, height: 18,
              margin: const EdgeInsets.symmetric(horizontal: 9),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: filled ? AppColors.teal : Colors.transparent,
                border: Border.all(color: filled ? AppColors.teal : AppColors.grey3, width: 2),
              ),
            );
          }),
        ),
        const SizedBox(height: 26),
        _numpad(
          onDigit: (d) {
            if (_passcode.length < 4) {
              setState(() {
                _passcode.add(d);
                if (_passcode.length == 4) Future.delayed(const Duration(milliseconds: 180), _next);
              });
            }
          },
          onBack: () { if (_passcode.isNotEmpty) setState(() => _passcode.removeLast()); },
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.lock_outline_rounded, size: 14, color: AppColors.teal),
            const SizedBox(width: 8),
            Expanded(child: Text('Avoid obvious codes: 1234, 0000, or your birth year.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal))),
          ]),
        ),
      ],
    );
  }

  // ── Step 4: Email verify ──────────────────────────────────────────────────

  Widget _buildEmailVerifyStep() {
    return Column(
      children: [
        RichText(
          text: TextSpan(
            style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2, height: 1.5),
            children: [
              const TextSpan(text: 'Enter the 6-digit code sent to\n'),
              TextSpan(
                text: _emailCtrl.text.isNotEmpty ? _emailCtrl.text : 'hamza@email.com',
                style: GoogleFonts.dmSans(fontWeight: FontWeight.w700, color: AppColors.black, fontSize: 13),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _otpBoxes(),
        const SizedBox(height: 18),
        _numpad(
          onDigit: (d) {
            if (_otp.length < 6) {
              setState(() {
                _otp.add(d);
                if (_otp.length == 6) Future.delayed(const Duration(milliseconds: 180), _next);
              });
            }
          },
          onBack: () { if (_otp.isNotEmpty) setState(() => _otp.removeLast()); },
        ),
        const SizedBox(height: 14),
        GestureDetector(
          onTap: _countdown == 0
              ? () { setState(() { _otp.clear(); }); _startCountdown(); }
              : null,
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3),
              children: [
                const TextSpan(text: 'Resend code '),
                TextSpan(
                  text: _countdown > 0 ? 'in 0:${_countdown.toString().padLeft(2, '0')}' : 'now',
                  style: GoogleFonts.dmSans(
                    color: _countdown == 0 ? AppColors.teal : AppColors.grey3,
                    fontWeight: _countdown == 0 ? FontWeight.w700 : FontWeight.w400,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: widget.onDone,
          child: Text('Skip for now', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.teal, fontWeight: FontWeight.w600)),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.amberBg, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.warning_amber_outlined, size: 14, color: AppColors.amber),
            const SizedBox(width: 8),
            Expanded(child: Text('Some features require email verification. Complete later from Profile.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.amber))),
          ]),
        ),
      ],
    );
  }

  // ── Shared numpad ─────────────────────────────────────────────────────────

  Widget _numpad({required void Function(int) onDigit, required VoidCallback onBack}) {
    const keys = ['1','2','3','4','5','6','7','8','9','','0','⌫'];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 2.8,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: keys.map((k) {
        if (k.isEmpty) return const SizedBox();
        return GestureDetector(
          onTap: () {
            if (k == '⌫') {
              onBack();
            } else {
              onDigit(int.parse(k));
            }
          },
          child: Container(
            decoration: BoxDecoration(
              color: k == '⌫' ? AppColors.redBg : AppColors.grey6,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: k == '⌫'
                ? const Icon(Icons.backspace_outlined, size: 18, color: AppColors.red2)
                : Text(k, style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.black)),
          ),
        );
      }).toList(),
    );
  }
}
