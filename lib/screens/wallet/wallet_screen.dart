import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';

class WalletScreen extends StatefulWidget {
  final Function(String) onNav;
  const WalletScreen({super.key, required this.onNav});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  bool _hidden = false;
  int _activeCurrency = 0;
  String? _filterType; // null=all, 'sent', 'received', 'converted'

  // Mutable wallet — currencies can be added/removed
  List<Map<String, dynamic>> _currencies = [
    {'code': 'PKR', 'flag': '🇵🇰', 'name': 'Pakistani Rupee', 'symbol': 'Rs',  'amount': '2,671,521', 'rate': '',                  'change': '',     'color1': const Color(0xFF2A7A6F), 'color2': const Color(0xFF1B5C4F)},
    {'code': 'GBP', 'flag': '🇬🇧', 'name': 'British Pound',   'symbol': '£',   'amount': '2,340.00',  'rate': '1 GBP = Rs 358.40', 'change': '+0.8%','color1': const Color(0xFF1A3C6E), 'color2': const Color(0xFF0D2244)},
    {'code': 'USD', 'flag': '🇺🇸', 'name': 'US Dollar',        'symbol': '\$',  'amount': '1,890.50',  'rate': '1 USD = Rs 279.20', 'change': '-0.3%','color1': const Color(0xFF1E5C3A), 'color2': const Color(0xFF0D3A22)},
    {'code': 'EUR', 'flag': '🇪🇺', 'name': 'Euro',             'symbol': '€',   'amount': '1,200.00',  'rate': '1 EUR = Rs 301.60', 'change': '+1.2%','color1': const Color(0xFF4A2080), 'color2': const Color(0xFF2D1050)},
  ];

  // All currencies available to add
  static const List<Map<String, dynamic>> _allCurrencies = [
    {'code': 'AED', 'flag': '🇦🇪', 'name': 'UAE Dirham',         'symbol': 'AED', 'amount': '0.00', 'rate': '1 AED = Rs 76.00',  'change': '+0.2%','color1': Color(0xFF7B3200), 'color2': Color(0xFF4A1E00)},
    {'code': 'SAR', 'flag': '🇸🇦', 'name': 'Saudi Riyal',         'symbol': 'SAR', 'amount': '0.00', 'rate': '1 SAR = Rs 74.50',  'change': '+0.1%','color1': Color(0xFF145A32), 'color2': Color(0xFF0A3621)},
    {'code': 'CAD', 'flag': '🇨🇦', 'name': 'Canadian Dollar',     'symbol': 'CA\$','amount': '0.00', 'rate': '1 CAD = Rs 206.00', 'change': '-0.1%','color1': Color(0xFFC0392B), 'color2': Color(0xFF8E1A10)},
    {'code': 'AUD', 'flag': '🇦🇺', 'name': 'Australian Dollar',   'symbol': 'A\$', 'amount': '0.00', 'rate': '1 AUD = Rs 182.00', 'change': '+0.3%','color1': Color(0xFF1A5276), 'color2': Color(0xFF0E2F47)},
    {'code': 'CHF', 'flag': '🇨🇭', 'name': 'Swiss Franc',         'symbol': 'Fr',  'amount': '0.00', 'rate': '1 CHF = Rs 315.00', 'change': '+0.5%','color1': Color(0xFF922B21), 'color2': Color(0xFF641E16)},
    {'code': 'TRY', 'flag': '🇹🇷', 'name': 'Turkish Lira',        'symbol': '₺',   'amount': '0.00', 'rate': '1 TRY = Rs 8.60',   'change': '-0.8%','color1': Color(0xFF922B21), 'color2': Color(0xFF5B0000)},
  ];

  static const Map<String, List<Map<String, dynamic>>> _txnsByCode = {
    'PKR': [
      {'icon': 'in',  'name': 'Salary from UK',     'sub': 'Today · GBP → PKR',     'amount': '+Rs 71,680', 'credit': true},
      {'icon': 'out', 'name': 'Sent to Ali Khan',   'sub': 'Yesterday · Internal',  'amount': '-Rs 10,000', 'credit': false},
      {'icon': 'in',  'name': 'Profit Credited',    'sub': '22 May · Shariah',       'amount': '+Rs 677',    'credit': true},
      {'icon': 'out', 'name': 'Withdrawal',         'sub': '20 May · Bank',          'amount': '-Rs 50,000', 'credit': false},
      {'icon': 'in',  'name': 'From Fatima Raza',   'sub': '15 May · Transfer',      'amount': '+Rs 5,000',  'credit': true},
    ],
    'GBP': [
      {'icon': 'out', 'name': 'Sent to Ali Khan',   'sub': 'Today · GBP → PKR',     'amount': '-£200.00',   'credit': false},
      {'icon': 'in',  'name': 'Salary deposit',     'sub': '15 May · GBP',          'amount': '+£3,200',    'credit': true},
      {'icon': 'out', 'name': 'Sent to Sana Malik', 'sub': '12 May · GBP → PKR',    'amount': '-£150.00',   'credit': false},
      {'icon': 'swap','name': 'Converted to USD',   'sub': '10 May · Rate 1.27',     'amount': '-£800.00',   'credit': false},
      {'icon': 'in',  'name': 'From Omar Farooq',   'sub': '5 May · GBP',           'amount': '+£420.00',   'credit': true},
    ],
    'USD': [
      {'icon': 'in',  'name': 'Freelance Payment',  'sub': 'Today · USD',            'amount': '+\$1,200',   'credit': true},
      {'icon': 'out', 'name': 'Wire to Pakistan',   'sub': '20 May · USD → PKR',     'amount': '-\$500.00',  'credit': false},
      {'icon': 'in',  'name': 'From Bilal Ahmed',   'sub': '18 May · USD',           'amount': '+\$350.00',  'credit': true},
      {'icon': 'swap','name': 'Converted from GBP', 'sub': '10 May · Rate 1.27',     'amount': '+\$1,016',   'credit': true},
    ],
    'EUR': [
      {'icon': 'in',  'name': 'EU Client Payment',  'sub': '21 May · EUR',           'amount': '+€800.00',   'credit': true},
      {'icon': 'swap','name': 'Converted to PKR',   'sub': '15 May · Rate 301.6',    'amount': '-€400.00',   'credit': false},
      {'icon': 'out', 'name': 'SEPA Transfer',      'sub': '10 May · EUR',           'amount': '-€200.00',   'credit': false},
    ],
  };

  List<Map<String, dynamic>> get _filteredTxns {
    final code = _currencies[_activeCurrency]['code'] as String;
    final txns = _txnsByCode[code] ?? [];
    if (_filterType == null) return txns;
    if (_filterType == 'received') return txns.where((t) => t['credit'] == true).toList();
    if (_filterType == 'sent') return txns.where((t) => t['credit'] == false && t['icon'] != 'swap').toList();
    if (_filterType == 'converted') return txns.where((t) => t['icon'] == 'swap').toList();
    return txns;
  }

  void _removeCurrency(int index) {
    if (_currencies.length <= 1) return;
    setState(() {
      _currencies.removeAt(index);
      if (_activeCurrency >= _currencies.length) {
        _activeCurrency = _currencies.length - 1;
      } else if (_activeCurrency > index) {
        _activeCurrency--;
      }
      _filterType = null;
    });
  }

  void _reorderCurrencies(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final activeCode = _currencies[_activeCurrency]['code'] as String;
      final item = _currencies.removeAt(oldIndex);
      _currencies.insert(newIndex, item);
      _activeCurrency = _currencies.indexWhere((c) => c['code'] == activeCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final c = _currencies[_activeCurrency];
    final cardColor1 = c['color1'] as Color;
    final cardColor2 = c['color2'] as Color;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Header
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, top, 16, 0),
            child: Row(
              children: [
                Image.asset('assets/images/Logo2.png', height: 72, fit: BoxFit.contain),
                const Spacer(),
                GestureDetector(
                  onTap: _showAddCard,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.teal,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: AppColors.teal.withOpacity(0.30), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: Row(children: [
                      const Icon(Icons.add_rounded, size: 14, color: Colors.white),
                      const SizedBox(width: 5),
                      Text('Add', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white)),
                    ]),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => widget.onNav('notifications'),
                  child: Container(width: 34, height: 34, decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(11)), alignment: Alignment.center, child: const Icon(Icons.notifications_outlined, size: 18, color: AppColors.grey1)),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 92),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Balance card ──────────────────────────────────────
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 380),
                    curve: Curves.easeOutCubic,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [cardColor1, cardColor2],
                      ),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(color: cardColor1.withOpacity(0.50), blurRadius: 28, spreadRadius: -4, offset: const Offset(0, 12)),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(26),
                      child: Stack(
                        children: [
                          // Diagonal texture lines
                          Positioned.fill(
                            child: CustomPaint(painter: _WalletCardTexturePainter()),
                          ),
                          // Glow circles for depth
                          Positioned(
                            right: -48, top: -48,
                            child: Container(
                              width: 200, height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.07),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 40, bottom: -30,
                            child: Container(
                              width: 110, height: 110,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.05),
                              ),
                            ),
                          ),
                          // Card content
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.14),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          c['code'] as String,
                                          style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: 0.4),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        c['name'] as String,
                                        style: GoogleFonts.dmSans(fontSize: 12, color: Colors.white.withOpacity(0.75), fontWeight: FontWeight.w500),
                                      ),
                                    ]),
                                    GestureDetector(
                                      onTap: () => setState(() => _hidden = !_hidden),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.14),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Row(children: [
                                          Icon(_hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 12, color: Colors.white.withOpacity(0.85)),
                                          const SizedBox(width: 4),
                                          Text(_hidden ? 'Show' : 'Hide', style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.85), fontWeight: FontWeight.w600)),
                                        ]),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                AnimatedCrossFade(
                                  duration: const Duration(milliseconds: 220),
                                  crossFadeState: _hidden ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                                  firstChild: Text(
                                    '${c['symbol']}  ••••••',
                                    style: GoogleFonts.dmSans(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1.0),
                                  ),
                                  secondChild: Text(
                                    '${c['symbol']} ${c['amount']}',
                                    style: GoogleFonts.dmSans(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1.0),
                                  ),
                                ),
                                if ((c['rate'] as String).isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Row(children: [
                                    Text(c['rate'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.60))),
                                    if ((c['change'] as String).isNotEmpty) ...[
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(6)),
                                        child: Text(c['change'] as String, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                                      ),
                                    ],
                                  ]),
                                ] else
                                  const SizedBox(height: 4),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ── Currency tabs — drag to reorder, long-press drag ──
                  SizedBox(
                    height: 80,
                    child: ReorderableListView(
                      scrollDirection: Axis.horizontal,
                      onReorder: _reorderCurrencies,
                      buildDefaultDragHandles: false,
                      proxyDecorator: (child, index, animation) => child,
                      children: List.generate(_currencies.length, (i) {
                        final cc = _currencies[i];
                        final active = i == _activeCurrency;
                        final tabColor = cc['color1'] as Color;
                        return ReorderableDragStartListener(
                          key: ValueKey(cc['code']),
                          index: i,
                          child: GestureDetector(
                            onTap: () => setState(() { _activeCurrency = i; _filterType = null; }),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOutCubic,
                              margin: const EdgeInsets.only(right: 8, bottom: 6),
                              width: 72,
                              decoration: BoxDecoration(
                                color: active ? tabColor : AppColors.grey6,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: active
                                    ? [BoxShadow(color: tabColor.withOpacity(0.38), blurRadius: 12, offset: const Offset(0, 5))]
                                    : null,
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(cc['flag'] as String, style: const TextStyle(fontSize: 20, height: 1.2)),
                                        const SizedBox(height: 3),
                                        Text(
                                          cc['code'] as String,
                                          style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w800, color: active ? Colors.white : AppColors.grey2),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (_currencies.length > 1)
                                    Positioned(
                                      top: 5, right: 5,
                                      child: GestureDetector(
                                        onTap: () => _removeCurrency(i),
                                        child: Container(
                                          width: 17, height: 17,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: active ? Colors.white.withOpacity(0.22) : AppColors.grey4.withOpacity(0.7),
                                          ),
                                          alignment: Alignment.center,
                                          child: Icon(Icons.close_rounded, size: 10, color: active ? Colors.white : AppColors.grey2),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ── Live Rates ────────────────────────────────────────
                  Row(children: [
                    Text('Live Rates', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.black)),
                    const SizedBox(width: 6),
                    Container(width: 6, height: 6, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.green)),
                  ]),
                  const SizedBox(height: 10),
                  AppCard(
                    child: Column(
                      children: [
                        ['GBP', 'PKR', '358.40', '+0.8%', true],
                        ['USD', 'PKR', '279.20', '-0.3%', false],
                        ['EUR', 'PKR', '301.60', '+1.2%', true],
                        ['GBP', 'USD', '1.2712', '+0.1%', true],
                      ].asMap().entries.map((e) {
                        final r = e.value;
                        final isLast = e.key == 3;
                        final up = r[4] as bool;
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                          decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                                decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(7)),
                                child: Text(r[0] as String, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.grey1)),
                              ),
                              const SizedBox(width: 6),
                              Icon(Icons.east_rounded, size: 11, color: AppColors.grey4),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                                decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(7)),
                                child: Text(r[1] as String, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.grey1)),
                              ),
                              const Spacer(),
                              Text(r[2] as String, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                  color: up ? AppColors.greenBg : AppColors.redBg,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(r[3] as String, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: up ? AppColors.green : AppColors.red2)),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ── Transactions ──────────────────────────────────────
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Transactions', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.black)),
                      GestureDetector(
                        onTap: _showFilter,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                          decoration: BoxDecoration(
                            color: _filterType != null ? AppColors.teal : AppColors.grey6,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(children: [
                            Icon(Icons.tune_rounded, size: 12, color: _filterType != null ? Colors.white : AppColors.grey2),
                            const SizedBox(width: 4),
                            Text(
                              _filterType != null ? _filterType![0].toUpperCase() + _filterType!.substring(1) : 'Filter',
                              style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: _filterType != null ? Colors.white : AppColors.grey2),
                            ),
                          ]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  AppCard(
                    child: Column(
                      children: _filteredTxns.isEmpty
                          ? [Padding(
                              padding: const EdgeInsets.all(24),
                              child: Center(child: Text('No transactions', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3))),
                            )]
                          : _filteredTxns.asMap().entries.map((e) {
                              final t = e.value;
                              final isLast = e.key == _filteredTxns.length - 1;
                              final credit = t['credit'] as bool;
                              final isSwap = t['icon'] == 'swap';
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 40, height: 40,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: isSwap ? const Color(0xFFEEF2FF) : (credit ? AppColors.greenBg : AppColors.redBg),
                                      ),
                                      alignment: Alignment.center,
                                      child: Icon(
                                        isSwap ? Icons.sync_alt_rounded : (credit ? Icons.south_west_rounded : Icons.north_east_rounded),
                                        size: 16,
                                        color: isSwap ? const Color(0xFF4F46E5) : (credit ? AppColors.green : AppColors.red2),
                                      ),
                                    ),
                                    const SizedBox(width: 11),
                                    Expanded(
                                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                        Text(t['name'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                                        Text(t['sub'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                                      ]),
                                    ),
                                    Text(
                                      t['amount'] as String,
                                      style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: credit ? AppColors.green : AppColors.black),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                    ),
                  ),
                  const SizedBox(height: 92),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconBtn(String label, IconData icon, Color bg, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 46, height: 46,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(15)),
            alignment: Alignment.center,
            child: Icon(icon, size: 20, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(label, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white.withOpacity(0.9))),
        ],
      ),
    );
  }

  void _showFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Filter Transactions', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8, runSpacing: 8,
              children: [
                _filterChip(ctx, null, 'All'),
                _filterChip(ctx, 'received', 'Received'),
                _filterChip(ctx, 'sent', 'Sent'),
                _filterChip(ctx, 'converted', 'Converted'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(BuildContext ctx, String? value, String label) {
    final active = _filterType == value;
    return GestureDetector(
      onTap: () {
        setState(() => _filterType = value);
        Navigator.pop(ctx);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? AppColors.teal : AppColors.grey6,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: active ? AppColors.teal : AppColors.grey5),
        ),
        child: Text(label, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: active ? Colors.white : AppColors.grey2)),
      ),
    );
  }

  void _showAddMoney() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      isScrollControlled: true,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Add Money', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 14),
            _addOpt(ctx, Icons.account_balance_outlined, 'Bank Transfer', 'Sort code · Instant', AppColors.tealBg, AppColors.teal),
            const SizedBox(height: 8),
            _addOpt(ctx, Icons.credit_card_outlined, 'Debit / Credit Card', 'Visa · Mastercard · 1.5% fee', const Color(0xFFEEF2FF), const Color(0xFF4F46E5)),
            const SizedBox(height: 8),
            _addOpt(ctx, Icons.phone_iphone_rounded, 'Apple / Google Pay', 'Instant · No fee', AppColors.greenBg, AppColors.green),
          ],
        ),
      ),
    );
  }

  Widget _addOpt(BuildContext ctx, IconData icon, String title, String sub, Color bg, Color accent) {
    return GestureDetector(
      onTap: () { Navigator.pop(ctx); },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
        child: Row(
          children: [
            Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: accent.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 18, color: accent)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
              Text(sub, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
            ])),
            Icon(Icons.chevron_right_rounded, size: 18, color: accent),
          ],
        ),
      ),
    );
  }

  void _showConvert() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: _ConvertSheet(),
      ),
    );
  }

  void _showAddCard() {
    final existingCodes = _currencies.map((c) => c['code'] as String).toSet();
    final available = _allCurrencies.where((c) => !existingCodes.contains(c['code'])).toList();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      isScrollControlled: true,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: MediaQuery.of(ctx).viewInsets.bottom + 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Add Currency', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 4),
            Text('Open a wallet in another currency', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
            const SizedBox(height: 16),
            if (available.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(child: Text('All currencies already added', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3))),
              )
            else
              ...available.map((c) {
                final up = !(c['change'] as String).startsWith('-');
                return GestureDetector(
                  onTap: () {
                    setState(() => _currencies.add(Map<String, dynamic>.from(c)));
                    Navigator.pop(ctx);
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.grey5)),
                    child: Row(children: [
                      Text(c['flag'] as String, style: const TextStyle(fontSize: 24)),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(c['code'] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.black)),
                        Text(c['name'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                      ])),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(color: up ? AppColors.greenBg : AppColors.redBg, borderRadius: BorderRadius.circular(6)),
                        child: Text(c['change'] as String, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: up ? AppColors.green : AppColors.red2)),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 28, height: 28,
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.tealBg),
                        alignment: Alignment.center,
                        child: const Icon(Icons.add_rounded, size: 16, color: AppColors.teal),
                      ),
                    ]),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _ConvertSheet extends StatefulWidget {
  @override
  State<_ConvertSheet> createState() => _ConvertSheetState();
}

class _ConvertSheetState extends State<_ConvertSheet> {
  String _from = 'GBP';
  String _to = 'PKR';
  final _ctrl = TextEditingController(text: '200');

  static const _rates = {'GBP': 358.4, 'USD': 279.2, 'EUR': 301.6};
  static const _currencies = ['GBP', 'USD', 'EUR', 'PKR'];

  String get _result {
    final amt = double.tryParse(_ctrl.text) ?? 0;
    if (_to == 'PKR') return 'Rs ${(amt * (_rates[_from] ?? 1)).toStringAsFixed(0)}';
    final fromRate = _rates[_from] ?? 1;
    final toRate = _rates[_to] ?? 1;
    return '${(amt * fromRate / toRate).toStringAsFixed(2)} $_to';
  }

  String get _prefix {
    const map = {'GBP': '£ ', 'USD': '\$ ', 'EUR': '€ ', 'PKR': 'Rs '};
    return map[_from] ?? '£ ';
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Convert', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            GestureDetector(onTap: () => Navigator.pop(context), child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.close, size: 16, color: AppColors.grey2))),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: _picker('From', _from, _currencies.where((c) => c != _to).toList(), (v) => setState(() => _from = v))),
            GestureDetector(
              onTap: () => setState(() { final t = _from; _from = _to == 'PKR' ? 'GBP' : _to; _to = t; }),
              child: Container(margin: const EdgeInsets.fromLTRB(8, 16, 8, 0), padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.swap_horiz_rounded, color: AppColors.teal, size: 18)),
            ),
            Expanded(child: _picker('To', _to, _currencies.where((c) => c != _from).toList(), (v) => setState(() => _to = v))),
          ]),
          const SizedBox(height: 12),
          TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.black),
            decoration: InputDecoration(
              prefixText: _prefix,
              prefixStyle: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.teal),
              filled: true, fillColor: AppColors.grey6,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('You receive', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
              Text(_result, style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.teal)),
            ]),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
              child: Center(child: Text('Convert Now', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _picker(String label, String value, List<String> opts, ValueChanged<String> onChange) {
    final v = opts.contains(value) ? value : opts.first;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.3)),
      const SizedBox(height: 5),
      DropdownButtonFormField<String>(
        value: v,
        onChanged: (val) { if (val != null) onChange(val); },
        style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black),
        decoration: InputDecoration(
          filled: true, fillColor: AppColors.grey6,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
        ),
        items: opts.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
      ),
    ]);
  }
}

class _WalletCardTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.03)
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;
    const spacing = 14.0;
    final total = (size.width + size.height) / spacing;
    for (int i = 0; i < total.ceil(); i++) {
      final x = i * spacing;
      canvas.drawLine(Offset(x, 0), Offset(x - size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter _) => false;
}
