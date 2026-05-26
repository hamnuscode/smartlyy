import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/tag_chip.dart';

class KYCProcessingScreen extends StatefulWidget {
  final VoidCallback onDone;

  const KYCProcessingScreen({super.key, required this.onDone});

  @override
  State<KYCProcessingScreen> createState() => _KYCProcessingScreenState();
}

class _KYCProcessingScreenState extends State<KYCProcessingScreen> {
  int _progress = 0;

  static const _items = ['Phone verified', 'Details confirmed', 'Identity check', 'Account activated'];

  @override
  void initState() {
    super.initState();
    _runProgress();
  }

  void _runProgress() {
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => _progress++);
      if (_progress < _items.length) {
        _runProgress();
      } else {
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) widget.onDone();
        });
      }
    });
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
            child: Center(
              child: Image.asset('assets/images/Logo2.png', height: 72),
            ),
          ),
          Expanded(
          child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 40, 28, 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.tealBg,
                  boxShadow: AppColors.shadowTeal,
                ),
                alignment: Alignment.center,
                child: const Text('🔐', style: TextStyle(fontSize: 36)),
              ),
              const SizedBox(height: 24),
              Text('Setting up your account', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black), textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('Identity check usually takes under 2 minutes', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3), textAlign: TextAlign.center),
              const SizedBox(height: 32),
              AppCard(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: _items.asMap().entries.map((e) {
                    final done = e.key < _progress;
                    final active = e.key == _progress;
                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: e.key < _items.length - 1
                          ? BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5)))
                          : null,
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: 28, height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: done ? AppColors.greenBg : active ? AppColors.tealBg : AppColors.grey5,
                              border: Border.all(
                                color: done ? AppColors.green : active ? AppColors.teal : AppColors.grey4,
                                width: 2,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              done ? '✓' : active ? '⟳' : '○',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: done ? AppColors.green : active ? AppColors.teal : AppColors.grey3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              e.value,
                              style: GoogleFonts.dmSans(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: e.key <= _progress ? AppColors.black : AppColors.grey3,
                              ),
                            ),
                          ),
                          if (done) TagChip(text: 'Done', color: AppColors.green),
                          if (active) TagChip(text: 'Checking…', color: AppColors.teal),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),
              Text('Powered by Onfido · 256-bit encryption', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3), textAlign: TextAlign.center),
            ],
          ),
          ),
          ),
        ],
      ),
    );
  }
}
