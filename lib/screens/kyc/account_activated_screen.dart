import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/app_card.dart';

class AccountActivatedScreen extends StatelessWidget {
  final VoidCallback onDone;

  const AccountActivatedScreen({super.key, required this.onDone});

  static const _items = [
    {'icon': '✅', 'label': 'PKR Wallet',                    'sub': 'Ready to use'},
    {'icon': '✅', 'label': 'USD · GBP · EUR · AED Wallets', 'sub': 'Ready to use'},
    {'icon': '✅', 'label': 'Virtual Visa Card',              'sub': 'Activate below'},
    {'icon': '✅', 'label': 'Send money',                     'sub': 'Up to £500/month (Tier 1)'},
    {'icon': '✅', 'label': 'Shariah profit',                 'sub': 'Enable in Wallet tab'},
    {'icon': '🔒', 'label': 'Physical Visa Card',             'sub': 'Complete full KYC to unlock'},
    {'icon': '🔒', 'label': 'Named account details',          'sub': 'Verify freelance activity'},
    {'icon': '🔒', 'label': 'Higher limits',                  'sub': 'Complete Tier 2 verification'},
  ];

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
            child: Center(
              child: Image.asset('assets/images/Logo2.png', height: 72),
            ),
          ),
          Expanded(child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        width: 88, height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.greenBg,
                          boxShadow: [
                            BoxShadow(color: const Color(0x4022C55E), blurRadius: 32, offset: const Offset(0, 8)),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: const Text('🎉', style: TextStyle(fontSize: 40)),
                      ),
                      const SizedBox(height: 20),
                      Text('You\'re all set!', style: GoogleFonts.dmSans(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.black)),
                      const SizedBox(height: 6),
                      Text(
                        'Your Smartlyy account is ready. Here\'s what\'s unlocked:',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey3, height: 1.6),
                      ),
                      const SizedBox(height: 28),
                      AppCard(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: _items.asMap().entries.map((e) {
                            final locked = e.value['icon'] == '🔒';
                            return Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: e.key < _items.length - 1
                                  ? BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5)))
                                  : null,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 24,
                                    child: Text(e.value['icon']!, style: const TextStyle(fontSize: 16), textAlign: TextAlign.center),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          e.value['label']!,
                                          style: GoogleFonts.dmSans(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w700,
                                            color: locked ? AppColors.grey3 : AppColors.black,
                                          ),
                                        ),
                                        Text(e.value['sub']!, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TealButton(text: 'Go to My Account →', onTap: onDone),
            ],
          ),
          )),
        ],
      ),
    );
  }
}
