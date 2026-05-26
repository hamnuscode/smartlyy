import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/app_theme.dart';
import 'theme/app_colors.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/carousel/carousel_screen.dart';
import 'screens/welcome/welcome_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/registration_flow.dart';
import 'screens/onboarding/eligibility_screener.dart';
import 'screens/kyc/kyc_flow.dart';
import 'screens/kyc/kyc_processing_screen.dart';
import 'screens/kyc/account_activated_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/wallet/wallet_screen.dart';
import 'screens/cards/cards_screen.dart';
import 'screens/insights/insights_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/notifications/notifications_screen.dart';
import 'screens/freelancer/freelancer_unlock_screen.dart';
import 'screens/freelancer/freelancer_pending_screen.dart';
import 'screens/send/send_flow_screen.dart';
import 'widgets/common/bottom_nav_bar.dart';

// Status bar brightness signal — set by screens with coloured backgrounds
final statusBarLight = ValueNotifier<bool>(true);

enum AppScreen {
  splash,
  carousel,
  welcome,
  login,
  register,
  screener,
  kyc,
  kycWait,
  activated,
  home,
  wallet,
  cards,
  insights,
  notifications,
  profile,
  freelancer,
  flPending,
  send,
}

class SmartlyyApp extends StatelessWidget {
  const SmartlyyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smartlyy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: kIsWeb ? const _WebPhoneFrame() : const _AppRoot(),
    );
  }
}

// ─── iPhone Frame ────────────────────────────────────────────────────────────

class _WebPhoneFrame extends StatelessWidget {
  const _WebPhoneFrame();

  static const double _w = 393;
  static const double _h = 852;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Center(
        child: Container(
          width: _w + 20,
          height: _h + 20,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(58),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.65),
                blurRadius: 90,
                spreadRadius: 8,
                offset: const Offset(0, 36),
              ),
              BoxShadow(
                color: AppColors.teal.withOpacity(0.08),
                blurRadius: 120,
                spreadRadius: 20,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                border: Border.all(color: const Color(0xFF2C2C2E), width: 10),
                borderRadius: BorderRadius.circular(50),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(42),
                // Nested MaterialApp gives the inner app its own Navigator + Overlay,
                // so modal bottom sheets are clipped within the phone frame.
                child: MaterialApp(
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light,
                  builder: (ctx, child) => MediaQuery(
                    data: const MediaQueryData(
                      size: Size(_w, _h),
                      padding: EdgeInsets.only(top: 52),
                      viewPadding: EdgeInsets.only(top: 52),
                      viewInsets: EdgeInsets.zero,
                      devicePixelRatio: 3.0,
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        child!,
                        Positioned(
                          top: 0, left: 0, right: 0,
                          child: ValueListenableBuilder<bool>(
                            valueListenable: statusBarLight,
                            builder: (_, isLight, __) => _IOSStatusBar(isLight: isLight),
                          ),
                        ),
                        Positioned(
                          bottom: 6, left: 0, right: 0,
                          child: Center(
                            child: Container(
                              width: 120, height: 4,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.18),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  home: const _AppRoot(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─── iOS Status Bar ───────────────────────────────────────────────────────────

class _IOSStatusBar extends StatefulWidget {
  final bool isLight;
  const _IOSStatusBar({required this.isLight});

  @override
  State<_IOSStatusBar> createState() => _IOSStatusBarState();
}

class _IOSStatusBarState extends State<_IOSStatusBar> {
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final h = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final m = now.minute.toString().padLeft(2, '0');
    final fg = widget.isLight ? Colors.white : const Color(0xFF0B1215);

    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 14, 18, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '$h:$m',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: fg,
                letterSpacing: -0.4,
              ),
            ),
            const Spacer(),
            // Dynamic Island
            Container(
              width: 96, height: 30,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15),
              ),
            ),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _SignalBars(color: fg),
                const SizedBox(width: 6),
                Icon(Icons.wifi_rounded, size: 15, color: fg),
                const SizedBox(width: 6),
                _BatteryIcon(color: fg),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SignalBars extends StatelessWidget {
  final Color color;
  const _SignalBars({required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(4, (i) => Container(
        width: 3,
        height: 4.0 + i * 2.5,
        margin: const EdgeInsets.only(right: 1.5),
        decoration: BoxDecoration(
          color: color.withOpacity(i < 3 ? 1.0 : 0.3),
          borderRadius: BorderRadius.circular(0.8),
        ),
      )),
    );
  }
}

class _BatteryIcon extends StatelessWidget {
  final Color color;
  const _BatteryIcon({required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 22, height: 12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: color.withOpacity(0.4), width: 1),
          ),
          padding: const EdgeInsets.all(1.5),
          child: FractionallySizedBox(
            widthFactor: 0.78,
            alignment: Alignment.centerLeft,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.green,
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
        ),
        Container(
          width: 2, height: 5,
          decoration: BoxDecoration(
            color: color.withOpacity(0.4),
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(1),
              bottomRight: Radius.circular(1),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── App Root (navigation state) ─────────────────────────────────────────────

class _AppRoot extends StatefulWidget {
  const _AppRoot();

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  AppScreen _screen = AppScreen.splash;
  int _dir = 1; // 1=forward/right-to-left, -1=backward/left-to-right
  bool _navCollapsed = false;
  double _lastScrollOffset = 0;

  static const _order = [
    AppScreen.splash, AppScreen.carousel, AppScreen.welcome,
    AppScreen.login, AppScreen.register, AppScreen.screener,
    AppScreen.kyc, AppScreen.kycWait, AppScreen.activated,
    AppScreen.home, AppScreen.wallet, AppScreen.send,
    AppScreen.cards, AppScreen.insights, AppScreen.notifications,
    AppScreen.profile, AppScreen.freelancer, AppScreen.flPending,
  ];

  static const _lightScreens = {AppScreen.splash, AppScreen.welcome};

  NavTab? get _activeTab {
    switch (_screen) {
      case AppScreen.home:     return NavTab.home;
      case AppScreen.wallet:   return NavTab.wallet;
      case AppScreen.send:     return NavTab.send;
      case AppScreen.cards:    return NavTab.cards;
      case AppScreen.insights: return NavTab.insights;
      default:                 return null;
    }
  }

  bool _handleScroll(ScrollNotification notif) {
    if (notif is ScrollUpdateNotification) {
      final delta = notif.scrollDelta ?? 0;
      final pixels = notif.metrics.pixels;
      if (pixels <= 8) {
        if (_navCollapsed) setState(() => _navCollapsed = false);
      } else if (delta > 8) {
        if (!_navCollapsed) setState(() => _navCollapsed = true);
      } else if (delta < -6) {
        if (_navCollapsed) setState(() => _navCollapsed = false);
      }
      _lastScrollOffset = pixels;
    }
    return false;
  }

  void _nav(AppScreen s) {
    final ci = _order.indexOf(_screen);
    final ni = _order.indexOf(s);
    _lastScrollOffset = 0;
    setState(() {
      _dir = ni >= ci ? 1 : -1;
      _screen = s;
      _navCollapsed = false;
    });
    statusBarLight.value = _lightScreens.contains(s);
  }

  void _navByName(String name) {
    switch (name) {
      case 'home':          _nav(AppScreen.home); break;
      case 'send':          _nav(AppScreen.send); break;
      case 'wallet':        _nav(AppScreen.wallet); break;
      case 'cards':         _nav(AppScreen.cards); break;
      case 'insights':      _nav(AppScreen.insights); break;
      case 'profile':       _nav(AppScreen.profile); break;
      case 'notifications': _nav(AppScreen.notifications); break;
      default:              _nav(AppScreen.home); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;
    final tab = _activeTab;
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScroll,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 340),
            transitionBuilder: (child, animation) {
              final entering = child.key == ValueKey(_screen);
              final d = _dir.toDouble();
              if (entering) {
                return SlideTransition(
                  position: Tween<Offset>(begin: Offset(d, 0), end: Offset.zero)
                      .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                  child: child,
                );
              }
              return SlideTransition(
                position: Tween<Offset>(begin: Offset(-d * 0.22, 0), end: Offset.zero)
                    .animate(CurvedAnimation(parent: animation, curve: Curves.easeInCubic)),
                child: FadeTransition(
                  opacity: Tween<double>(begin: 0.4, end: 1.0).animate(animation),
                  child: child,
                ),
              );
            },
            layoutBuilder: (cur, prev) => Stack(
              fit: StackFit.expand,
              children: [...prev, if (cur != null) cur],
            ),
            child: KeyedSubtree(key: ValueKey(_screen), child: _buildScreen()),
          ),
          if (tab != null)
            Positioned(
              bottom: bottomPad + 16,
              left: 0,
              right: 0,
              child: Center(
                child: GlassNavBar(
                  active: tab,
                  collapsed: _navCollapsed,
                  onChanged: (t) => _navByName(t.name),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildScreen() {
    switch (_screen) {
      case AppScreen.splash:
        return SplashScreen(onDone: () => _nav(AppScreen.carousel));
      case AppScreen.carousel:
        return CarouselScreen(
          onCreate: () => _nav(AppScreen.welcome),
          onLogin: () => _nav(AppScreen.login),
        );
      case AppScreen.welcome:
        return WelcomeScreen(
          onCreate: () => _nav(AppScreen.register),
          onLogin: () => _nav(AppScreen.login),
        );
      case AppScreen.login:
        return LoginScreen(
          onBack: () => _nav(AppScreen.welcome),
          onDone: () => _nav(AppScreen.home),
        );
      case AppScreen.register:
        return RegistrationFlow(
          onBack: () => _nav(AppScreen.welcome),
          onDone: () => _nav(AppScreen.screener),
        );
      case AppScreen.screener:
        return EligibilityScreener(
          onBack: () => _nav(AppScreen.register),
          onDone: () => _nav(AppScreen.kyc),
        );
      case AppScreen.kyc:
        return KYCFlow(
          onBack: () => _nav(AppScreen.screener),
          onDone: () => _nav(AppScreen.kycWait),
        );
      case AppScreen.kycWait:
        return KYCProcessingScreen(onDone: () => _nav(AppScreen.activated));
      case AppScreen.activated:
        return AccountActivatedScreen(onDone: () => _nav(AppScreen.home));
      case AppScreen.home:
        return HomeScreen(
          onNav: _navByName,
          onUnlock: () => _nav(AppScreen.freelancer),
        );
      case AppScreen.wallet:
        return WalletScreen(onNav: _navByName);
      case AppScreen.cards:
        return CardsScreen(onNav: _navByName);
      case AppScreen.insights:
        return InsightsScreen(onNav: _navByName);
      case AppScreen.notifications:
        return NotificationsScreen(onNav: _navByName);
      case AppScreen.profile:
        return ProfileScreen(onNav: _navByName);
      case AppScreen.freelancer:
        return FreelancerUnlockScreen(
          onBack: () => _nav(AppScreen.home),
          onDone: () => _nav(AppScreen.flPending),
        );
      case AppScreen.flPending:
        return FreelancerPendingScreen(onNav: _navByName);
      case AppScreen.send:
        return SendFlowScreen(onNav: _navByName);
    }
  }
}

// ─── Shared utility: show teal snackbar ──────────────────────────────────────

void showSmartSnack(BuildContext ctx, String msg) {
  ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
    content: Text(msg, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
    backgroundColor: AppColors.teal,
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    duration: const Duration(seconds: 2),
  ));
}
