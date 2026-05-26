import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../app.dart';

class SplashScreen extends StatefulWidget {
  final VoidCallback onDone;

  const SplashScreen({super.key, required this.onDone});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainCtrl;
  late AnimationController _pulseCtrl;
  late AnimationController _loadCtrl;

  late Animation<double> _fadeIn;
  late Animation<double> _scaleIn;
  late Animation<double> _slideUp;
  late Animation<double> _pulse;
  late Animation<double> _loadProgress;

  @override
  void initState() {
    super.initState();
    statusBarLight.value = true;

    _mainCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..repeat(reverse: true);
    _loadCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

    _fadeIn = CurvedAnimation(parent: _mainCtrl, curve: const Interval(0.0, 0.7, curve: Curves.easeOut));
    _scaleIn = Tween<double>(begin: 0.75, end: 1.0).animate(
      CurvedAnimation(parent: _mainCtrl, curve: const Interval(0.0, 0.8, curve: Curves.easeOutBack)),
    );
    _slideUp = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: _mainCtrl, curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic)),
    );
    _pulse = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _loadProgress = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _loadCtrl, curve: Curves.easeInOut),
    );

    _mainCtrl.forward();
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _loadCtrl.forward();
    });

    Future.delayed(const Duration(milliseconds: 2400), () {
      if (mounted) widget.onDone();
    });
  }

  @override
  void dispose() {
    _mainCtrl.dispose();
    _pulseCtrl.dispose();
    _loadCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-0.4, -1),
            end: Alignment(0.6, 1),
            colors: [AppColors.teal, AppColors.tealDark],
          ),
        ),
        child: Stack(
          children: [
            // Decorative blobs
            Positioned(
              top: -80, right: -80,
              child: Container(width: 280, height: 280,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.05))),
            ),
            Positioned(
              bottom: 80, left: -70,
              child: Container(width: 240, height: 240,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.04))),
            ),
            Positioned(
              top: 160, left: -50,
              child: Container(width: 160, height: 160,
                decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withOpacity(0.03))),
            ),

            // Main content
            SafeArea(
              child: AnimatedBuilder(
                animation: Listenable.merge([_mainCtrl, _pulseCtrl]),
                builder: (context, _) {
                  return Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: FadeTransition(
                            opacity: _fadeIn,
                            child: Transform.translate(
                              offset: Offset(0, _slideUp.value),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Logo card — black with red glow
                                  Transform.scale(
                                    scale: _pulse.value,
                                    child: Container(
                                      width: 160,
                                      height: 160,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(40),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.35),
                                            blurRadius: 40,
                                            offset: const Offset(0, 14),
                                          ),
                                          BoxShadow(
                                            color: const Color(0xFFE53E3E).withOpacity(0.18),
                                            blurRadius: 60,
                                            offset: const Offset(0, 8),
                                            spreadRadius: -4,
                                          ),
                                        ],
                                      ),
                                      clipBehavior: Clip.hardEdge,
                                      child: Transform.scale(
                                        scale: 1.65,
                                        child: Image.asset(
                                          'assets/images/IconLogo.png',
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 28),

                                  // App name
                                  ScaleTransition(
                                    scale: _scaleIn,
                                    child: Text(
                                      'smartlyy',
                                      style: GoogleFonts.dmSans(
                                        fontSize: 40,
                                        fontWeight: FontWeight.w900,
                                        color: AppColors.white,
                                        letterSpacing: -1.5,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),

                                  // Tagline
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _tagWord('SEND', red: false),
                                      _tagDiv(),
                                      _tagWord('RECEIVE', red: false),
                                      _tagDiv(),
                                      _tagWord('SPEND', red: true),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Loading bar + footer
                      FadeTransition(
                        opacity: _fadeIn,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(48, 0, 48, 48),
                          child: Column(
                            children: [
                              // Thin animated progress bar
                              AnimatedBuilder(
                                animation: _loadProgress,
                                builder: (_, __) => ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: Container(
                                    height: 2,
                                    width: double.infinity,
                                    color: Colors.white.withOpacity(0.12),
                                    alignment: Alignment.centerLeft,
                                    child: FractionallySizedBox(
                                      widthFactor: _loadProgress.value,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(4),
                                          gradient: LinearGradient(
                                            colors: [Colors.white.withOpacity(0.5), Colors.white],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'FCA AUTHORISED · REGULATED · SECURE',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.dmSans(
                                  fontSize: 10,
                                  color: Colors.white.withOpacity(0.35),
                                  letterSpacing: 1.2,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tagWord(String text, {required bool red}) => Text(
    text,
    style: GoogleFonts.dmSans(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: red ? const Color(0xFFE53E3E) : Colors.white.withOpacity(0.8),
      letterSpacing: 1.4,
    ),
  );

  Widget _tagDiv() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Text('|',
      style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.3), fontWeight: FontWeight.w300)),
  );
}
