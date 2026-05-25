import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../models/currency_model.dart';
import '../../models/transaction_model.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/bottom_nav_bar.dart';

class HomeScreen extends StatefulWidget {
  final Function(String) onNav;
  final VoidCallback onUnlock;

  const HomeScreen({super.key, required this.onNav, required this.onUnlock});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hidden = false;
  String _addMoneyTab = 'bank'; // bank | card | wallet
  int _currencyIdx = 0;

  static const _balanceCurrencies = [
    {'code': 'PKR', 'flag': 'PK', 'symbol': 'Rs', 'amount': '2,671,521'},
    {'code': 'GBP', 'flag': '🇬🇧', 'symbol': '£', 'amount': '7,453'},
    {'code': 'USD', 'flag': '🇺🇸', 'symbol': '\$', 'amount': '9,557'},
    {'code': 'EUR', 'flag': '🇪🇺', 'symbol': '€', 'amount': '8,904'},
  ];

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.grey6,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, topPad + 8, 16, 10),
            child: Row(
              children: [
                Image.asset('assets/images/Logo2.png', height: 38, fit: BoxFit.contain),
                const Spacer(),
                GestureDetector(
                  onTap: () => widget.onNav('notifications'),
                  child: Stack(
                    children: [
                      Container(
                        width: 34, height: 34,
                        decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(11)),
                        alignment: Alignment.center,
                        child: const Icon(Icons.notifications_outlined, size: 18, color: AppColors.grey1),
                      ),
                      Positioned(
                        top: 6, right: 6,
                        child: Container(width: 7, height: 7, decoration: const BoxDecoration(color: AppColors.red2, shape: BoxShape.circle)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => widget.onNav('profile'),
                  child: Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.person_outline_rounded, size: 18, color: AppColors.teal),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBalanceCard(),
                  const SizedBox(height: 12),
                  _buildQuickActions(),
                  const SizedBox(height: 14),
                  _buildShariahCard(),
                  const SizedBox(height: 14),
                  _buildFreelancerBanner(),
                  const SizedBox(height: 14),
                  _buildCurrenciesSection(),
                  const SizedBox(height: 14),
                  _buildRecentActivity(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          BottomNavBar(
            active: NavTab.home,
            onChanged: (tab) => widget.onNav(tab.name),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F0F0F),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.45), blurRadius: 24, offset: const Offset(0, 10)),
          BoxShadow(color: AppColors.teal.withOpacity(0.2), blurRadius: 32, offset: const Offset(0, 6)),
        ],
      ),
      child: Stack(
        children: [
          // Diagonal texture
          Positioned.fill(child: CustomPaint(painter: _BalanceCardTexturePainter())),
          // Teal glow — bottom
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.teal.withOpacity(0.25)],
                ),
              ),
            ),
          ),
          Positioned(bottom: 0, left: 0, right: 0, child: Container(height: 2, color: AppColors.teal.withOpacity(0.5))),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Welcome back', style: GoogleFonts.dmSans(fontSize: 10, color: Colors.white.withOpacity(0.65))),
                    Text('Hamza Qureshi', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.white)),
                  ]),
                  GestureDetector(
                    onTap: () => setState(() => _hidden = !_hidden),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(7)),
                      child: Text(_hidden ? 'Show' : 'Hide', style: GoogleFonts.dmSans(fontSize: 11, color: Colors.white.withOpacity(0.8))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text('TOTAL BALANCE', style: GoogleFonts.dmSans(fontSize: 10, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w600, letterSpacing: 0.5)),
              const SizedBox(height: 3),
              GestureDetector(
                onTap: () => setState(() => _currencyIdx = (_currencyIdx + 1) % _balanceCurrencies.length),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(_balanceCurrencies[_currencyIdx]['flag']!.length == 2
                        ? _balanceCurrencies[_currencyIdx]['flag']!
                        : _balanceCurrencies[_currencyIdx]['flag']!,
                      style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.white, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 3),
                    Text(_balanceCurrencies[_currencyIdx]['code']!, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.white, fontWeight: FontWeight.w700)),
                    const SizedBox(width: 2),
                    const Icon(Icons.swap_horiz_rounded, size: 12, color: Colors.white),
                  ]),
                ),
              ),
              const SizedBox(height: 4),
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 200),
                crossFadeState: _hidden ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                firstChild: Text('${_balanceCurrencies[_currencyIdx]['symbol']} ••••••', style: GoogleFonts.dmSans(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.white, letterSpacing: -0.8)),
                secondChild: Text('${_balanceCurrencies[_currencyIdx]['symbol']} ${_balanceCurrencies[_currencyIdx]['amount']}', style: GoogleFonts.dmSans(fontSize: 30, fontWeight: FontWeight.w900, color: AppColors.white, letterSpacing: -0.8)),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => widget.onNav('send'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), border: Border.all(color: Colors.white.withOpacity(0.2)), borderRadius: BorderRadius.circular(11)),
                        child: Center(child: Text('Send', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.white))),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: _showAddMoney,
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(11)),
                        child: Center(child: Text('Add Money', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.teal))),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),        // Column
        ),          // Padding
        ],          // Stack children
      ),            // Stack
      ),            // Container
    );              // ClipRRect
  }

  Widget _buildQuickActions() {
    final actions = [
      (Icons.arrow_upward_rounded, 'Send',    'send'),
      (Icons.arrow_downward_rounded, 'Receive', 'receive'),
      (Icons.swap_horiz_rounded, 'Convert', 'convert'),
      (Icons.credit_card_rounded, 'Cards',  'cards'),
    ];
    return Row(
      children: actions.asMap().entries.map((e) {
        final item = e.value;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              if (item.$3 == 'receive') {
                _showReceive();
              } else if (item.$3 == 'convert') {
                _showConvert();
              } else {
                widget.onNav(item.$3);
              }
            },
            child: Container(
              margin: EdgeInsets.only(right: e.key < actions.length - 1 ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: AppColors.shadow,
              ),
              child: Column(
                children: [
                  Container(
                    width: 34, height: 34,
                    decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: Icon(item.$1, size: 17, color: AppColors.teal),
                  ),
                  const SizedBox(height: 5),
                  Text(item.$2, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.grey1)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildShariahCard() {
    return AppCard(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFFBF0), Color(0xFFFFF8E1)],
      ),
      border: Border.all(color: const Color(0x35C9A84C)),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFF5E9C0), borderRadius: BorderRadius.circular(6)),
                    child: Text('Shariah Profit', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gold)),
                  ),
                ]),
                const SizedBox(height: 6),
                Text('Rs 125,000', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black)),
                const SizedBox(height: 2),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3),
                    children: [
                      const TextSpan(text: 'Earning '),
                      TextSpan(text: '6.5% p.a.', style: GoogleFonts.dmSans(color: AppColors.gold, fontWeight: FontWeight.w700, fontSize: 11)),
                      const TextSpan(text: ' · Rs 677 this month'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: const Color(0xFFF5E9C0), borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.trending_up_rounded, size: 22, color: AppColors.gold),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _buildFreelancerBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.amberBg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.amber.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: AppColors.amber.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.work_outline_rounded, size: 18, color: AppColors.amber),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Unlock named USD account', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black)),
                Text('For freelancers — routing + IBAN', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey2)),
              ],
            ),
          ),
          GestureDetector(
            onTap: widget.onUnlock,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.amber, borderRadius: BorderRadius.circular(9)),
              child: Text('Apply', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.white)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrenciesSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Your Currencies', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
            GestureDetector(
              onTap: () => widget.onNav('wallet'),
              child: Text('View all', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.7,
          ),
          itemCount: CurrencyModel.defaults.length,
          itemBuilder: (_, i) {
            final c = CurrencyModel.defaults[i];
            final isPositive = c.change.startsWith('+');
            final isNegative = c.change.startsWith('-');
            return GestureDetector(
              onTap: () => widget.onNav('wallet'),
              child: AppCard(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(c.code, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.grey1)),
                        if (c.change.isNotEmpty)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: isPositive ? AppColors.greenBg : isNegative ? AppColors.redBg : AppColors.grey6,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Text(c.change, style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w700, color: isPositive ? AppColors.green : isNegative ? AppColors.red2 : AppColors.grey3)),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _hidden ? '••••' : '${c.symbol} ${c.amount}',
                      style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black),
                    ),
                    const SizedBox(height: 2),
                    Expanded(child: Text(c.rate, style: GoogleFonts.dmSans(fontSize: 9, color: AppColors.grey3), overflow: TextOverflow.ellipsis)),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Recent Activity', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
            GestureDetector(
              onTap: () => widget.onNav('wallet'),
              child: Text('See all', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        AppCard(
          child: Column(
            children: TransactionModel.defaults.asMap().entries.map((e) {
              final t = e.value;
              final isLast = e.key == TransactionModel.defaults.length - 1;
              return GestureDetector(
                onTap: () => _showTxnDetail(t),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                  child: Row(
                    children: [
                      Container(
                        width: 38, height: 38,
                        decoration: BoxDecoration(
                          color: t.isCredit ? AppColors.greenBg : AppColors.redBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          t.isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                          size: 16,
                          color: t.amountColor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.name, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                            Text(t.subtitle, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                          ],
                        ),
                      ),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(t.amount, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: t.amountColor)),
                        const SizedBox(height: 2),
                        const Icon(Icons.chevron_right_rounded, size: 14, color: AppColors.grey4),
                      ]),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  void _showAddMoney() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (_) => StatefulBuilder(
        builder: (ctx, ss) => Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Money', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.close, size: 16, color: AppColors.grey2)),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              // Method tabs
              Row(
                children: [
                  _addMoneyTabBtn(ss, 'bank', Icons.account_balance_outlined, 'Bank'),
                  const SizedBox(width: 8),
                  _addMoneyTabBtn(ss, 'card', Icons.credit_card_outlined, 'Card'),
                  const SizedBox(width: 8),
                  _addMoneyTabBtn(ss, 'wallet', Icons.phone_iphone_rounded, 'Pay'),
                ],
              ),
              const SizedBox(height: 16),
              if (_addMoneyTab == 'bank') _bankTransferView(ctx)
              else if (_addMoneyTab == 'card') _cardPayView(ctx)
              else _applePayView(ctx),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addMoneyTabBtn(StateSetter ss, String tab, IconData icon, String label) {
    final active = _addMoneyTab == tab;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() { _addMoneyTab = tab; ss(() {}); }),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? AppColors.teal : AppColors.grey6,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18, color: active ? Colors.white : AppColors.grey2),
              const SizedBox(height: 3),
              Text(label, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: active ? Colors.white : AppColors.grey2)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bankTransferView(BuildContext ctx) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Bank Transfer Details', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.black)),
              const SizedBox(height: 10),
              ...[
                ['Account Name', 'Smartlyy Ltd'],
                ['Sort Code', '60-83-71'],
                ['Account No', '14829034'],
                ['Reference', 'HAMZA-7234'],
              ].map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(r[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                  Row(children: [
                    Text(r[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black)),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(Icons.copy_rounded, size: 13, color: AppColors.teal),
                    ),
                  ]),
                ]),
              )),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(11)),
          child: Row(children: [
            const Icon(Icons.info_outline_rounded, size: 14, color: AppColors.teal),
            const SizedBox(width: 8),
            Expanded(child: Text('Transfers usually arrive within 2 hours', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal))),
          ]),
        ),
      ],
    );
  }

  Widget _cardPayView(BuildContext ctx) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('AMOUNT', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.3)),
        const SizedBox(height: 6),
        TextField(
          controller: TextEditingController(text: ''),
          keyboardType: TextInputType.number,
          style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.black),
          decoration: InputDecoration(
            hintText: '0.00',
            hintStyle: GoogleFonts.dmSans(fontSize: 18, color: AppColors.grey4),
            prefixText: '£ ',
            prefixStyle: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.teal),
            filled: true, fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
        ),
        const SizedBox(height: 10),
        Text('CARD NUMBER', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.3)),
        const SizedBox(height: 6),
        TextField(
          keyboardType: TextInputType.number,
          style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black),
          decoration: InputDecoration(
            hintText: '•••• •••• •••• ••••',
            hintStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4),
            prefixIcon: const Icon(Icons.credit_card_outlined, size: 18, color: AppColors.grey3),
            filled: true, fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          ),
        ),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _miniTf('MM / YY')),
          const SizedBox(width: 8),
          Expanded(child: _miniTf('CVV')),
        ]),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => Navigator.pop(ctx),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text('Add £0.00', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
        const SizedBox(height: 4),
        Center(child: Text('1.5% fee applies', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey4))),
      ],
    );
  }

  Widget _applePayView(BuildContext ctx) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.apple_rounded, size: 28, color: Colors.white),
              ),
              const SizedBox(height: 10),
              Text('Apple Pay / Google Pay', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
              const SizedBox(height: 4),
              Text('Instant · No additional fee', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => Navigator.pop(ctx),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(14)),
            child: Center(child: Text('Pay with Apple Pay', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () => Navigator.pop(ctx),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.grey5)),
            child: Center(child: Text('Pay with Google Pay', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.grey1))),
          ),
        ),
      ],
    );
  }

  Widget _miniTf(String hint) {
    return TextField(
      keyboardType: TextInputType.number,
      style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4),
        filled: true, fillColor: AppColors.grey6,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      ),
    );
  }

  void _showReceive() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (ctx) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 16),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Receive Money', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
              GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.close, size: 16, color: AppColors.grey2)),
              ),
            ]),
            const SizedBox(height: 16),
            Container(
              width: 160, height: 160,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.grey5, width: 2),
                boxShadow: AppColors.shadow,
              ),
              padding: const EdgeInsets.all(10),
              child: CustomPaint(
                painter: _QrPainter(),
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
              child: Column(children: [
                Text('@hamza.smartlyy', style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.teal)),
                const SizedBox(height: 2),
                Text('Smartlyy handle', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal)),
              ]),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: _outlineBtn('Copy Handle', Icons.copy_rounded, () {})),
              const SizedBox(width: 8),
              Expanded(child: _outlineBtn('Share', Icons.share_rounded, () {})),
            ]),
          ],
        ),
      ),
    );
  }

  void _showConvert() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: _ConvertSheet(),
      ),
    );
  }

  void _showTxnDetail(TransactionModel t) {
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
              width: 52, height: 52,
              decoration: BoxDecoration(color: t.isCredit ? AppColors.greenBg : AppColors.redBg, borderRadius: BorderRadius.circular(16)),
              alignment: Alignment.center,
              child: Icon(t.isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded, size: 22, color: t.amountColor),
            ),
            const SizedBox(height: 10),
            Text(t.name, style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.black)),
            Text(t.subtitle, style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
            const SizedBox(height: 4),
            Text(t.amount, style: GoogleFonts.dmSans(fontSize: 26, fontWeight: FontWeight.w900, color: t.amountColor)),
            const SizedBox(height: 16),
            AppCard(
              padding: const EdgeInsets.all(14),
              child: Column(children: [
                ...[
                  ['Status',    t.isCredit ? 'Received' : 'Sent'],
                  ['Reference', 'TXN-2026-0${t.name.hashCode.abs() % 9000 + 1000}'],
                  ['Date',      t.subtitle.split('·').first.trim()],
                  ['Category',  t.isCredit ? 'Incoming' : 'Transfer'],
                ].asMap().entries.map((e) {
                  final isLast = e.key == 3;
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                      Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: e.key == 0 ? AppColors.green : AppColors.black)),
                    ]),
                  );
                }),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  Widget _outlineBtn(String label, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: AppColors.grey6,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.grey4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 14, color: AppColors.grey2),
            const SizedBox(width: 6),
            Text(label, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2)),
          ],
        ),
      ),
    );
  }
}

class _BalanceCardTexturePainter extends CustomPainter {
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

class _QrPainter extends CustomPainter {
  // Hardcoded 21×21 QR matrix for "@hamza.smartlyy" (Version 1 style mock)
  static const _data = [
    [1,1,1,1,1,1,1,0,1,0,1,0,1,1,1,1,1,1,1,1,1],
    [1,0,0,0,0,0,1,0,0,1,0,1,1,0,1,0,0,0,0,0,1],
    [1,0,1,1,1,0,1,0,1,0,1,0,1,0,1,0,1,1,1,0,1],
    [1,0,1,1,1,0,1,0,0,1,1,1,0,0,1,0,1,1,1,0,1],
    [1,0,1,1,1,0,1,0,1,0,0,0,1,0,1,0,1,1,1,0,1],
    [1,0,0,0,0,0,1,0,1,1,0,1,0,0,1,0,0,0,0,0,1],
    [1,1,1,1,1,1,1,0,1,0,1,0,1,0,1,1,1,1,1,1,1],
    [0,0,0,0,0,0,0,0,1,1,0,1,0,0,0,0,0,0,0,0,0],
    [1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0],
    [0,1,1,0,0,1,0,1,1,0,0,1,0,1,1,0,0,1,0,1,1],
    [1,0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1,1,0,1],
    [0,1,0,1,1,0,0,0,0,1,1,0,0,1,0,1,1,0,0,1,0],
    [1,1,0,0,1,1,1,1,1,0,1,0,1,1,0,0,1,1,1,1,1],
    [0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,0,0,0,0,0,1],
    [1,1,1,1,1,1,1,0,0,1,1,0,1,1,1,1,1,1,1,1,0],
    [1,0,0,0,0,0,1,0,1,0,1,1,0,0,1,0,0,0,0,0,1],
    [1,0,1,1,1,0,1,0,0,1,0,0,1,0,1,0,1,1,1,0,1],
    [1,0,1,1,1,0,1,0,1,1,1,0,0,0,1,0,1,1,1,0,1],
    [1,0,1,1,1,0,1,0,0,0,1,1,1,0,0,1,0,1,1,0,1],
    [1,0,0,0,0,0,1,0,1,0,0,1,0,1,1,0,0,0,0,1,0],
    [1,1,1,1,1,1,1,0,0,1,1,0,1,1,1,1,1,1,1,0,1],
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black..style = PaintingStyle.fill;
    final n = _data.length;
    final cell = size.width / n;
    for (int r = 0; r < n; r++) {
      for (int c = 0; c < n; c++) {
        if (_data[r][c] == 1) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(c * cell + 0.5, r * cell + 0.5, cell - 1, cell - 1),
              const Radius.circular(1),
            ),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ConvertSheet extends StatefulWidget {
  @override
  State<_ConvertSheet> createState() => _ConvertSheetState();
}

class _ConvertSheetState extends State<_ConvertSheet> {
  String _from = 'GBP';
  String _to = 'PKR';
  final _ctrl = TextEditingController(text: '200');

  static const _rates = {'GBP': 358.4, 'USD': 279.2, 'EUR': 301.6, 'AED': 76.0, 'SAR': 74.5};
  static const _currencies = ['GBP', 'USD', 'EUR', 'AED', 'SAR', 'PKR'];

  String get _result {
    final amt = double.tryParse(_ctrl.text) ?? 0;
    if (_to == 'PKR') return 'Rs ${(amt * (_rates[_from] ?? 1)).toStringAsFixed(0)}';
    final fromRate = _rates[_from] ?? 1;
    final toRate = _rates[_to] ?? 1;
    return '${(amt * fromRate / toRate).toStringAsFixed(2)} $_to';
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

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
            Text('Convert Currency', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(padding: const EdgeInsets.all(6), decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.close, size: 16, color: AppColors.grey2)),
            ),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            Expanded(child: _currencyBtn('From', _from, () => _pickCurrency(context, _currencies.where((c) => c != _to).toList(), (v) => setState(() => _from = v)))),
            GestureDetector(
              onTap: () => setState(() {
                final t = _from;
                _from = _currencies.contains(_to) && _to != _from ? _to : _currencies.first;
                _to = t;
              }),
              child: Container(margin: const EdgeInsets.symmetric(horizontal: 10), padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.swap_horiz_rounded, color: AppColors.teal, size: 18)),
            ),
            Expanded(child: _currencyBtn('To', _to, () => _pickCurrency(context, _currencies.where((c) => c != _from).toList(), (v) => setState(() => _to = v)))),
          ]),
          const SizedBox(height: 12),
          TextField(
            controller: _ctrl,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
            style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.black),
            decoration: InputDecoration(
              hintText: '0.00',
              prefixText: _from == 'PKR' ? 'Rs ' : _from == 'USD' ? '\$ ' : _from == 'EUR' ? '€ ' : _from == 'AED' ? 'AED ' : _from == 'SAR' ? 'SAR ' : '£ ',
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

  static const _currencyFlags = {
    'GBP': '🇬🇧', 'USD': '🇺🇸', 'EUR': '🇪🇺',
    'AED': '🇦🇪', 'SAR': '🇸🇦', 'PKR': '🇵🇰',
  };

  Widget _currencyBtn(String label, String value, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.3)),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: AppColors.grey6,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.grey4, width: 1.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Text(_currencyFlags[value] ?? '🌐', style: const TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  Text(value, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                ]),
                const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.grey3),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _pickCurrency(BuildContext ctx, List<String> opts, ValueChanged<String> onChange) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 14),
            Text('Select Currency', style: GoogleFonts.dmSans(fontSize: 16, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 10),
            ...opts.map((c) => GestureDetector(
              onTap: () { onChange(c); Navigator.pop(ctx); },
              child: Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  Text(_currencyFlags[c] ?? '🌐', style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Text(c, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                  const SizedBox(width: 8),
                  Text(_currencyName(c), style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }

  String _currencyName(String c) {
    const names = {'GBP': 'British Pound', 'USD': 'US Dollar', 'EUR': 'Euro', 'AED': 'UAE Dirham', 'SAR': 'Saudi Riyal', 'PKR': 'Pakistani Rupee'};
    return names[c] ?? c;
  }
}
