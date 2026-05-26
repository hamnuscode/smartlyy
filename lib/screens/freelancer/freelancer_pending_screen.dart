import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/app_card.dart';

class FreelancerPendingScreen extends StatelessWidget {
  final Function(String) onNav;

  const FreelancerPendingScreen({super.key, required this.onNav});

  static const _steps = [
    {'label': 'Application received',   'status': 'done'},
    {'label': 'Documents under review', 'status': 'active'},
    {'label': 'Compliance check',        'status': 'pending'},
    {'label': 'Accounts activated',      'status': 'pending'},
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
          Expanded(
          child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 40, 24, 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80, height: 80,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.amberBg),
                alignment: Alignment.center,
                child: const Text('⏳', style: TextStyle(fontSize: 36)),
              ),
              const SizedBox(height: 20),
              Text('Application Submitted', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 6),
              Text(
                'Our team is reviewing your documents. Usually 1–3 business days.',
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3, height: 1.6),
              ),
              const SizedBox(height: 24),
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: _steps.asMap().entries.map((e) {
                    final s = e.value['status']!;
                    final isDone = s == 'done';
                    final isActive = s == 'active';
                    final isLast = e.key == _steps.length - 1;

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                      child: Row(
                        children: [
                          Container(
                            width: 26, height: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isDone ? AppColors.greenBg : isActive ? AppColors.amberBg : AppColors.grey5,
                              border: Border.all(
                                color: isDone ? AppColors.green : isActive ? AppColors.amber : AppColors.grey4,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              isDone ? '✓' : isActive ? '⟳' : '○',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isDone ? AppColors.green : isActive ? AppColors.amber : AppColors.grey3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            e.value['label']!,
                            style: GoogleFonts.dmSans(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: s == 'pending' ? AppColors.grey3 : AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),
              TealButton(text: 'Back to Home', onTap: () => onNav('home')),
            ],
          ),
          ),
          ),
        ],
      ),
    );
  }
}
