import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class CarouselScreen extends StatefulWidget {
  final VoidCallback onLogin;
  final VoidCallback onCreate;

  const CarouselScreen({
    super.key,
    required this.onLogin,
    required this.onCreate,
  });

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  int _slide = 0;

  static final _slides = [
    _SlideData(
      icon: '💱',
      title: 'Multi-Currency Wallets',
      subtitle: 'Hold USD · GBP · EUR · SAR · AED · PKR — all in one app. No hidden fees.',
      buildVisual: _buildWalletVisual,
    ),
    _SlideData(
      icon: '✈️',
      title: 'Send Money Home — Best Rates',
      subtitle: 'Instant transfers to Pakistan. Transparent FX. Zero hidden charges.',
      buildVisual: _buildSendVisual,
    ),
    _SlideData(
      icon: '🏦',
      title: 'Named USD, GBP & EUR Accounts',
      subtitle: 'Your personal account number, routing & IBAN — for freelancers & IT exporters.',
      buildVisual: _buildAccountVisual,
    ),
    _SlideData(
      icon: '🕌',
      title: 'Shariah-Compliant Profit',
      subtitle: 'Earn halal returns on your PKR balance — powered by Bank Islami. 6–7% p.a.',
      buildVisual: _buildShariahVisual,
    ),
    _SlideData(
      icon: '💳',
      title: 'Visa Card — Spend Anywhere',
      subtitle: 'Virtual & physical Visa debit card. Zero transaction fees. Works worldwide.',
      buildVisual: _buildCardVisual,
    ),
  ];

  static Widget _buildWalletVisual(BuildContext context) {
    final items = [
      ['🇺🇸', 'USD'], ['🇬🇧', 'GBP'], ['🇪🇺', 'EUR'],
      ['🇸🇦', 'SAR'], ['🇦🇪', 'AED'], ['🇵🇰', 'PKR'],
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: items.map((item) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(item[0], style: const TextStyle(fontSize: 20)),
            const SizedBox(width: 6),
            Text(item[1], style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.white)),
          ],
        ),
      )).toList(),
    );
  }

  static Widget _buildSendVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: Column(children: [
                const Text('🇬🇧', style: TextStyle(fontSize: 28)),
                const SizedBox(height: 4),
                Text('Send £200', style: GoogleFonts.dmSans(fontSize: 12, color: Colors.white.withOpacity(0.7))),
              ])),
              Expanded(child: Column(children: [
                Text('→', style: TextStyle(color: AppColors.white, fontSize: 20)),
                const SizedBox(height: 2),
                Text('Instant ⚡', style: GoogleFonts.dmSans(fontSize: 10, color: Colors.white.withOpacity(0.6))),
              ])),
              Expanded(child: Column(children: [
                const Text('🇵🇰', style: TextStyle(fontSize: 28)),
                const SizedBox(height: 4),
                Text('Rs 71,240', style: GoogleFonts.dmSans(fontSize: 12, color: Colors.white.withOpacity(0.7))),
              ])),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '1 GBP = Rs 356.20 · Fee: £1.49',
              style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildAccountVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [['🇺🇸', 'USD'], ['🇬🇧', 'GBP'], ['🇪🇺', 'EUR']].map((item) =>
              Expanded(child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(children: [
                  Text(item[0], style: const TextStyle(fontSize: 18)),
                  Text(item[1], style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.white)),
                ]),
              ))
            ).toList(),
          ),
          const SizedBox(height: 12),
          ...[['Account', '39065480'], ['Routing', '026073150']].asMap().entries.map((e) =>
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(
                border: e.key == 0 ? Border(bottom: BorderSide(color: Colors.white.withOpacity(0.15))) : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.6))),
                  Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.white, fontFeatures: [const FontFeature.tabularFigures()])),
                ],
              ),
            )
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '✓ Receive from Upwork · Fiverr · Deel',
              style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.white),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildShariahVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('PKR Balance', style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.6))),
                const SizedBox(height: 4),
                Text('Rs 125,000', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.white)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('Profit Rate', style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.6))),
                const SizedBox(height: 4),
                Text('6.5%', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.goldLight)),
              ]),
            ],
          ),
          ...[['This Month', 'Rs 677'], ['Total Earned', 'Rs 4,732'], ['Partner', 'Bank Islami']]
              .map((item) => Container(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0x1AFFFFFF))),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(item[0], style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.6))),
                        Text(item[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.white)),
                      ],
                    ),
                  )),
        ],
      ),
    );
  }

  static Widget _buildCardVisual(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.05)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Smartlyy', style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.white)),
              Text('Virtual Debit', style: GoogleFonts.dmSans(fontSize: 12, color: Colors.white.withOpacity(0.7))),
            ],
          ),
          const SizedBox(height: 24),
          Text('•••• •••• •••• 4829', style: GoogleFonts.dmSans(fontSize: 13, color: Colors.white.withOpacity(0.6), letterSpacing: 3)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('VALID THRU', style: GoogleFonts.dmSans(fontSize: 9, color: Colors.white.withOpacity(0.5))),
                Text('09/28', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.white, fontWeight: FontWeight.w700)),
              ]),
              Text('VISA', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.white, letterSpacing: -0.5)),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_slide];
    final isLast = _slide == _slides.length - 1;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-0.6, -1),
            end: Alignment(0.6, 1),
            colors: [AppColors.teal, AppColors.tealDark],
          ),
        ),
        child: Stack(
          children: [
            Positioned(top: -80, right: -80, child: Container(width: 300, height: 300, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.04)))),
            Positioned(bottom: 200, left: -60, child: Container(width: 200, height: 200, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.03)))),
            SafeArea(
              child: Column(
                children: [
                  // Skip button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () => setState(() => _slide = _slides.length - 1),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              'Skip',
                              style: GoogleFonts.dmSans(
                                fontSize: 13,
                                color: Colors.white.withOpacity(0.6),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(28, 0, 28, 0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Text(slide.icon, style: const TextStyle(fontSize: 44)),
                          const SizedBox(height: 16),
                          Text(
                            slide.title,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.dmSans(
                              fontSize: 24,
                              fontWeight: FontWeight.w900,
                              color: AppColors.white,
                              letterSpacing: -0.5,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            slide.subtitle,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.dmSans(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.7),
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 24),
                          slide.buildVisual(context),
                        ],
                      ),
                    ),
                  ),

                  // Dots + CTA
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 20, 28, 28),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(_slides.length, (i) {
                            final isActive = i == _slide;
                            return GestureDetector(
                              onTap: () => setState(() => _slide = i),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                width: isActive ? 24 : 7,
                                height: 7,
                                margin: EdgeInsets.only(right: i < _slides.length - 1 ? 6 : 0),
                                decoration: BoxDecoration(
                                  color: isActive ? AppColors.white : Colors.white.withOpacity(0.35),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 20),
                        if (!isLast)
                          GestureDetector(
                            onTap: () => setState(() => _slide++),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Next →',
                                style: GoogleFonts.dmSans(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.teal,
                                ),
                              ),
                            ),
                          )
                        else
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: widget.onCreate,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      'Create Account',
                                      style: GoogleFonts.dmSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.teal,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: GestureDetector(
                                  onTap: widget.onLogin,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 15),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.15),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(color: Colors.white.withOpacity(0.25)),
                                    ),
                                    alignment: Alignment.center,
                                    child: Text(
                                      'Log In',
                                      style: GoogleFonts.dmSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideData {
  final String icon;
  final String title;
  final String subtitle;
  final Widget Function(BuildContext context) buildVisual;

  const _SlideData({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buildVisual,
  });
}
