import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/bottom_nav_bar.dart';

class CardsScreen extends StatefulWidget {
  final Function(String) onNav;
  const CardsScreen({super.key, required this.onNav});

  @override
  State<CardsScreen> createState() => _CardsScreenState();
}

class _CardsScreenState extends State<CardsScreen> {
  bool _frozen = false;
  bool _showDetails = false;
  int _limit = 3500;
  int _tab = 0; // 0=My Card, 1=Virtual, 2=Alerts
  static const int _totalLimit = 5000;

  static const List<Map<String, dynamic>> _cardTxns = [
    {'name': 'Tesco Express',    'sub': 'Today · Debit',         'amount': '-£12.50',  'icon': Icons.shopping_cart_outlined},
    {'name': 'Costa Coffee',     'sub': 'Yesterday · Debit',     'amount': '-£4.75',   'icon': Icons.coffee_outlined},
    {'name': 'TfL Travel',       'sub': '23 May · Contactless',  'amount': '-£3.40',   'icon': Icons.directions_subway_outlined},
    {'name': 'Amazon UK',        'sub': '22 May · Online',       'amount': '-£34.99',  'icon': Icons.local_shipping_outlined},
    {'name': 'Boots Pharmacy',   'sub': '20 May · Debit',        'amount': '-£8.20',   'icon': Icons.local_pharmacy_outlined},
    {'name': 'Deliveroo',        'sub': '19 May · In-app',       'amount': '-£22.80',  'icon': Icons.delivery_dining_outlined},
  ];

  static const _alerts = [
    {'title': 'Transaction Alert',  'sub': 'Notify on every payment',   'icon': Icons.receipt_long_outlined,    'active': true},
    {'title': 'Large Payment Alert','sub': 'Payments over £100',        'icon': Icons.warning_amber_outlined,   'active': true},
    {'title': 'Foreign Transaction','sub': 'When used abroad',          'icon': Icons.language_outlined,        'active': false},
    {'title': 'ATM Withdrawal',     'sub': 'Cash machine usage',        'icon': Icons.atm_outlined,             'active': true},
    {'title': 'Online Payment',     'sub': 'Card-not-present payments', 'icon': Icons.computer_outlined,        'active': false},
    {'title': 'Card Declined',      'sub': 'When a payment fails',      'icon': Icons.block_outlined,           'active': true},
  ];

  final List<bool> _alertStates = [true, true, false, true, false, true];

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.grey6,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, top + 8, 16, 10),
            child: Row(
              children: [
                Image.asset('assets/images/IconLogo.png', width: 28, height: 28, fit: BoxFit.contain),
                const SizedBox(width: 8),
                Text('Cards', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.4)),
                const Spacer(),
                GestureDetector(
                  onTap: _showAddCard,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(9)),
                    child: Row(children: [
                      const Icon(Icons.add_rounded, size: 14, color: AppColors.teal),
                      const SizedBox(width: 4),
                      Text('New Card', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.teal)),
                    ]),
                  ),
                ),
              ],
            ),
          ),

          // Tab bar
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: Row(
              children: [
                _tabBtn(0, 'My Card'),
                const SizedBox(width: 8),
                _tabBtn(1, 'Virtual'),
                const SizedBox(width: 8),
                _tabBtn(2, 'Alerts'),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: _tab == 0
                  ? _buildMyCard()
                  : _tab == 1
                      ? _buildVirtualTab()
                      : _buildAlertsTab(),
            ),
          ),

          BottomNavBar(active: NavTab.cards, onChanged: (t) => widget.onNav(t.name)),
        ],
      ),
    );
  }

  Widget _tabBtn(int idx, String label) {
    final active = _tab == idx;
    return GestureDetector(
      onTap: () => setState(() => _tab = idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.teal : AppColors.grey6,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(label, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: active ? Colors.white : AppColors.grey2)),
      ),
    );
  }

  Widget _buildMyCard() {
    return Column(
      children: [
        _buildCardVisual(),
        const SizedBox(height: 14),

        // Controls
        Row(
          children: [
            _controlBtn(
              _frozen ? Icons.ac_unit_rounded : Icons.ac_unit_outlined,
              _frozen ? 'Unfreeze' : 'Freeze',
              () => setState(() => _frozen = !_frozen),
              _frozen ? AppColors.tealBg : AppColors.white,
              _frozen ? AppColors.teal : AppColors.grey2,
            ),
            const SizedBox(width: 8),
            _controlBtn(
              _showDetails ? Icons.visibility_off_outlined : Icons.visibility_outlined,
              _showDetails ? 'Hide' : 'Details',
              () => setState(() => _showDetails = !_showDetails),
              AppColors.white, AppColors.grey2,
            ),
            const SizedBox(width: 8),
            _controlBtn(Icons.phone_iphone_rounded, 'Apple Pay', () => _showApplePay(), AppColors.white, AppColors.grey2),
            const SizedBox(width: 8),
            _controlBtn(Icons.block_outlined, 'Block', () {}, AppColors.white, AppColors.grey2),
          ],
        ),
        const SizedBox(height: 14),

        if (_frozen) ...[
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFF3B82F6).withOpacity(0.25))),
            child: Row(children: [
              const Icon(Icons.ac_unit_rounded, size: 18, color: Color(0xFF3B82F6)),
              const SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Card Frozen', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                Text('Tap Unfreeze to enable payments', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
              ])),
            ]),
          ),
          const SizedBox(height: 12),
        ],

        // Spending limit
        AppCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Monthly Spend', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                Text('£$_limit / £$_totalLimit', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.teal)),
              ]),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: _limit / _totalLimit,
                  backgroundColor: AppColors.grey5,
                  valueColor: AlwaysStoppedAnimation<Color>(_limit / _totalLimit > 0.8 ? AppColors.amber : AppColors.teal),
                  minHeight: 7,
                ),
              ),
              const SizedBox(height: 6),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('£${_totalLimit - _limit} remaining', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                GestureDetector(
                  onTap: () => _showLimitDialog(),
                  child: Text('Adjust', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal, fontWeight: FontWeight.w600)),
                ),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 14),

        if (_showDetails) ...[
          AppCard(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                ['Card Number', '4291 8834 5521 4291'],
                ['Expiry',       '09 / 28'],
                ['CVV',          '•••'],
                ['Cardholder',   'HAMZA QURESHI'],
              ].asMap().entries.map((e) {
                final isLast = e.key == 3;
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                    Row(children: [
                      Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                      if (e.key == 0 || e.key == 2) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.copy_rounded, size: 13, color: AppColors.teal),
                      ],
                    ]),
                  ]),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 14),
        ],

        // Activity
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Card Activity', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
          GestureDetector(
            onTap: _showAllActivity,
            child: Text('View all', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
          ),
        ]),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            children: _cardTxns.asMap().entries.map((e) {
              final t = e.value;
              final isLast = e.key == _cardTxns.length - 1;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                child: Row(children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: AppColors.redBg, borderRadius: BorderRadius.circular(12)),
                    alignment: Alignment.center,
                    child: Icon(t['icon'] as IconData, size: 16, color: AppColors.red2),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t['name'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                    Text(t['sub'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                  ])),
                  Text(t['amount'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                ]),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildVirtualTab() {
    return Column(
      children: [
        _buildCardVisual(virtual: true),
        const SizedBox(height: 14),
        AppCard(
          padding: const EdgeInsets.all(14),
          child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Online Payments', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.greenBg, borderRadius: BorderRadius.circular(6)), child: Text('Active', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.green))),
            ]),
            const SizedBox(height: 8),
            Text('Your virtual card is ready for online use. Use the card details for any web or app purchases.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3, height: 1.4)),
          ]),
        ),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _actionTile(Icons.refresh_rounded, 'New Card No.', 'Regenerate number', AppColors.tealBg, AppColors.teal, () {})),
          const SizedBox(width: 8),
          Expanded(child: _actionTile(Icons.pause_circle_outline_rounded, 'Pause Online', 'Block web purchases', const Color(0xFFFFFBEB), AppColors.amber, () {})),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _actionTile(Icons.shopping_bag_outlined, 'Merchant Lock', 'Limit to one merchant', AppColors.grey6, AppColors.grey2, () {})),
          const SizedBox(width: 8),
          Expanded(child: _actionTile(Icons.attach_money_rounded, 'Spend Cap', 'Set per-transaction limit', AppColors.grey6, AppColors.grey2, () {})),
        ]),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildAlertsTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            const Icon(Icons.notifications_active_outlined, size: 20, color: AppColors.teal),
            const SizedBox(width: 10),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Smart Alerts', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.teal)),
              Text('Get notified when your card is used', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal.withOpacity(0.75))),
            ])),
          ]),
        ),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            children: _alerts.asMap().entries.map((e) {
              final a = e.value;
              final isLast = e.key == _alerts.length - 1;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                child: Row(children: [
                  Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: _alertStates[e.key] ? AppColors.tealBg : AppColors.grey6, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: Icon(a['icon'] as IconData, size: 16, color: _alertStates[e.key] ? AppColors.teal : AppColors.grey3),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(a['title'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                    Text(a['sub'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                  ])),
                  _SlimSwitch(
                    value: _alertStates[e.key],
                    onChanged: (v) => setState(() => _alertStates[e.key] = v),
                  ),
                ]),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildCardVisual({bool virtual = false}) {
    final cardColors = _frozen
        ? [const Color(0xFF374151), const Color(0xFF1F2937)]
        : virtual
            ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
            : [const Color(0xFF0D0D0D), const Color(0xFF1A1A1A)];

    return Container(
      height: 200,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: cardColors,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 10)),
          if (!_frozen) BoxShadow(color: const Color(0xFFE53E3E).withOpacity(0.12), blurRadius: 32, offset: const Offset(0, 6)),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.07), width: 1),
      ),
      child: Stack(
        children: [
          // Subtle radial shimmer top-left
          Positioned(
            top: -50, left: -30,
            child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle,
              gradient: RadialGradient(colors: [Colors.white.withOpacity(0.04), Colors.transparent]))),
          ),
          // Red edge glow bottom-right
          Positioned(
            bottom: -20, right: -20,
            child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle,
              gradient: RadialGradient(colors: [const Color(0xFFE53E3E).withOpacity(0.18), Colors.transparent]))),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top row: Logo + VISA
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Image.asset('assets/images/Logo2.png', height: 22, fit: BoxFit.contain,
                    color: Colors.white, colorBlendMode: BlendMode.srcIn),
                  Row(children: [
                    if (_frozen)
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                        child: Text('FROZEN', style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w800, color: const Color(0xFF60A5FA), letterSpacing: 0.8))),
                    if (!_frozen) ...[
                      // Contactless icon (CustomPaint)
                      CustomPaint(painter: _ContactlessPainter(), size: const Size(20, 20)),
                      const SizedBox(width: 10),
                      // VISA wordmark
                      Text('VISA', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 1)),
                    ],
                  ]),
                ]),

                // Chip + card number row
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  CustomPaint(painter: _ChipPainter(), size: const Size(38, 28)),
                  const SizedBox(width: 14),
                  Text(
                    _showDetails ? '4291  8834  5521  4291' : '••••  ••••  ••••  4291',
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                ]),

                // Bottom row: name + expiry + debit label
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('ALYAS CHAUDARY', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.5)),
                    Text(_showDetails ? '09/28' : '••/••', style: GoogleFonts.dmSans(fontSize: 10, color: Colors.white.withOpacity(0.55), letterSpacing: 0.5)),
                  ]),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(virtual ? 'VIRTUAL' : 'DEBIT', style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white.withOpacity(0.7), letterSpacing: 1)),
                  ),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlBtn(IconData icon, String label, VoidCallback onTap, Color bg, Color fg) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14), boxShadow: AppColors.shadow),
          child: Column(children: [
            Icon(icon, size: 18, color: fg),
            const SizedBox(height: 3),
            Text(label, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: fg)),
          ]),
        ),
      ),
    );
  }

  Widget _actionTile(IconData icon, String title, String sub, Color bg, Color fg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 20, color: fg),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
          const SizedBox(height: 2),
          Text(sub, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
        ]),
      ),
    );
  }

  void _showApplePay() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.apple_rounded, size: 28, color: Colors.white),
            ),
            const SizedBox(height: 12),
            Text('Add to Apple Pay', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 6),
            Text('Card •••• 4291 has been added to\nyour Apple Wallet.', textAlign: TextAlign.center, style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3, height: 1.4)),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => Navigator.pop(ctx),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Text('Done', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAllActivity() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.75,
        maxChildSize: 0.92,
        minChildSize: 0.4,
        builder: (_, sc) => Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
                child: Column(children: [
                  Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(height: 14),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('All Card Activity', style: GoogleFonts.dmSans(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.black)),
                    GestureDetector(onTap: () => Navigator.pop(ctx), child: const Icon(Icons.close_rounded, size: 20, color: AppColors.grey3)),
                  ]),
                ]),
              ),
              Divider(height: 1, color: AppColors.grey5),
              Expanded(
                child: ListView.separated(
                  controller: sc,
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  itemCount: _cardTxns.length,
                  separatorBuilder: (_, __) => Divider(height: 1, color: AppColors.grey5),
                  itemBuilder: (_, i) {
                    final t = _cardTxns[i];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      child: Row(children: [
                        Container(
                          width: 38, height: 38,
                          decoration: BoxDecoration(color: AppColors.redBg, borderRadius: BorderRadius.circular(12)),
                          alignment: Alignment.center,
                          child: Icon(t['icon'] as IconData, size: 16, color: AppColors.red2),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t['name'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                          Text(t['sub'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                        ])),
                        Text(t['amount'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                      ]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddCard() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (ctx) => const _AddCardSheet(),
    );
  }

  // _addOpt helper removed — replaced by _AddCardSheet

  void _showLimitDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            Text('Adjust Spending Limit', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 16),
            StatefulBuilder(builder: (ctx2, ss) {
              return Column(children: [
                Text('£$_limit', style: GoogleFonts.dmSans(fontSize: 36, fontWeight: FontWeight.w900, color: AppColors.teal)),
                const SizedBox(height: 4),
                Text('per month', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                Slider(
                  value: _limit / _totalLimit,
                  onChanged: (v) { ss(() {}); setState(() => _limit = (v * _totalLimit).round()); },
                  activeColor: AppColors.teal,
                  inactiveColor: AppColors.grey5,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('£500', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                  Text('£$_totalLimit', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                ]),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
                    child: Center(child: Text('Save Limit', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
                  ),
                ),
              ]);
            }),
          ],
        ),
      ),
    );
  }
}

// ── Slim Premium Toggle ───────────────────────────────────────────────────────

class _SlimSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SlimSwitch({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 40, height: 22,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: value ? AppColors.teal : AppColors.grey4,
          borderRadius: BorderRadius.circular(11),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 16, height: 16,
            decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

// ── Add New Card Multi-Step Sheet ─────────────────────────────────────────────

class _AddCardSheet extends StatefulWidget {
  const _AddCardSheet();

  @override
  State<_AddCardSheet> createState() => _AddCardSheetState();
}

class _AddCardSheetState extends State<_AddCardSheet> {
  int _step = 0; // 0=type, 1=details, 2=confirm, 3=success
  int _selectedType = -1;
  final _nameCtrl = TextEditingController(text: 'HAMZA QURESHI');

  static const _types = [
    {'title': 'Standard Debit', 'sub': 'GBP · Everyday spending', 'icon': Icons.credit_card_outlined, 'accent': AppColors.teal, 'bg': AppColors.tealBg},
    {'title': 'Virtual Card',   'sub': 'Online purchases only',     'icon': Icons.computer_outlined,    'accent': Color(0xFF4F46E5), 'bg': Color(0xFFEEF2FF)},
    {'title': 'Travel Card',    'sub': 'Multi-currency · No FX fees','icon': Icons.travel_explore_rounded,'accent': AppColors.amber,'bg': Color(0xFFFFFBEB)},
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 14),
            Row(children: [
              if (_step > 0 && _step < 3)
                GestureDetector(
                  onTap: () => setState(() => _step--),
                  child: Container(
                    width: 32, height: 32,
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(9)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: AppColors.grey2),
                  ),
                ),
              Text(
                ['Choose Card Type', 'Card Details', 'Review & Order', 'Card Ordered!'][_step],
                style: GoogleFonts.dmSans(fontSize: 17, fontWeight: FontWeight.w900, color: AppColors.black),
              ),
              const Spacer(),
              if (_step < 3)
                GestureDetector(onTap: () => Navigator.pop(context), child: const Icon(Icons.close_rounded, size: 20, color: AppColors.grey3)),
            ]),
            const SizedBox(height: 16),
            if (_step == 0) _buildTypeStep(),
            if (_step == 1) _buildDetailsStep(),
            if (_step == 2) _buildConfirmStep(),
            if (_step == 3) _buildSuccessStep(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeStep() {
    return Column(
      children: [
        ...List.generate(_types.length, (i) {
          final t = _types[i];
          final sel = i == _selectedType;
          return GestureDetector(
            onTap: () => setState(() => _selectedType = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: sel ? (t['bg'] as Color) : AppColors.grey6,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: sel ? (t['accent'] as Color) : Colors.transparent, width: 1.5),
              ),
              child: Row(children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(color: (t['accent'] as Color).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                  child: Icon(t['icon'] as IconData, size: 18, color: t['accent'] as Color),
                ),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t['title'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                  Text(t['sub'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                ])),
                if (sel) const Icon(Icons.check_circle_rounded, size: 18, color: AppColors.teal)
                else const Icon(Icons.radio_button_unchecked_rounded, size: 18, color: AppColors.grey4),
              ]),
            ),
          );
        }),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: _selectedType >= 0 ? () => setState(() => _step = 1) : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: _selectedType >= 0 ? AppColors.teal : AppColors.grey5,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: Text('Continue →', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsStep() {
    final type = _types[_selectedType];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: type['bg'] as Color, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Icon(type['icon'] as IconData, size: 16, color: type['accent'] as Color),
            const SizedBox(width: 8),
            Text(type['title'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
          ]),
        ),
        const SizedBox(height: 16),
        Text('NAME ON CARD', style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.5)),
        const SizedBox(height: 6),
        TextField(
          controller: _nameCtrl,
          textCapitalization: TextCapitalization.characters,
          style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black, fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            hintText: 'YOUR NAME',
            filled: true,
            fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded, size: 14, color: AppColors.teal),
            const SizedBox(width: 8),
            Expanded(child: Text('Card will be delivered to your registered address in 3–5 business days.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal))),
          ]),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => setState(() => _step = 2),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text('Review Order →', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmStep() {
    final type = _types[_selectedType];
    return Column(
      children: [
        ...[
          ['Card Type',    type['title'] as String],
          ['Name on Card', _nameCtrl.text.isEmpty ? 'HAMZA QURESHI' : _nameCtrl.text],
          ['Currency',     'GBP'],
          ['Delivery',     '3–5 business days'],
          ['Fee',          'Free'],
        ].asMap().entries.map((e) => Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: e.key > 0 ? BoxDecoration(border: Border(top: BorderSide(color: AppColors.grey5))) : null,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
            Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
          ]),
        )),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: () => setState(() => _step = 3),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text('Confirm Order', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
      ],
    );
  }

  Widget _buildSuccessStep() {
    return Column(
      children: [
        Center(
          child: Column(children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.5, end: 1.0),
              duration: const Duration(milliseconds: 500),
              curve: Curves.elasticOut,
              builder: (_, v, child) => Transform.scale(scale: v, child: child),
              child: Container(
                width: 72, height: 72,
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.greenBg),
                alignment: Alignment.center,
                child: const Icon(Icons.check_rounded, size: 34, color: AppColors.green),
              ),
            ),
            const SizedBox(height: 14),
            Text('Card Ordered!', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 6),
            Text('Your ${_types[_selectedType]['title']} card\nis on its way to you.', textAlign: TextAlign.center, style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3, height: 1.4)),
          ]),
        ),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text('Done', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
      ],
    );
  }
}

class _ChipPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.fill;
    final borderPaint = Paint()
      ..color = const Color(0xFFB8960C)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    final rr = RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, size.height), const Radius.circular(4));
    canvas.drawRRect(rr, paint);
    canvas.drawRRect(rr, borderPaint);

    final linePaint = Paint()
      ..color = const Color(0xFFB8960C)
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;

    final w = size.width; final h = size.height;
    canvas.drawLine(Offset(w * 0.35, 0), Offset(w * 0.35, h), linePaint);
    canvas.drawLine(Offset(w * 0.65, 0), Offset(w * 0.65, h), linePaint);
    canvas.drawLine(Offset(0, h * 0.38), Offset(w, h * 0.38), linePaint);
    canvas.drawLine(Offset(0, h * 0.62), Offset(w, h * 0.62), linePaint);

    final holePaint = Paint()..color = const Color(0xFFB8960C).withOpacity(0.4)..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.36, h * 0.39, w * 0.28, h * 0.22), const Radius.circular(2)),
      holePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}

class _ContactlessPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final cx = size.width * 0.5;
    final cy = size.height * 0.5;

    for (int i = 0; i < 3; i++) {
      final r = 4.0 + i * 4.5;
      final sweep = 3.14159 * 0.6;
      canvas.drawArc(
        Rect.fromCircle(center: Offset(cx, cy), radius: r),
        -sweep / 2 - 3.14159 / 2,
        sweep,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
