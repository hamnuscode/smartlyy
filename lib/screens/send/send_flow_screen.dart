import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../constants/app_constants.dart';
import '../../models/currency_model.dart';
import '../../models/recipient_model.dart';
import '../../widgets/common/back_header.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/progress_bar_widget.dart';
import '../../widgets/common/app_card.dart';

class SendFlowScreen extends StatefulWidget {
  final Function(String) onNav;
  const SendFlowScreen({super.key, required this.onNav});

  @override
  State<SendFlowScreen> createState() => _SendFlowScreenState();
}

class _SendFlowScreenState extends State<SendFlowScreen> {
  int _step = 0;
  String _fromCurrency = 'GBP';
  String _toCountry = 'Pakistan';
  String _toCurrency = 'PKR';
  RecipientModel? _recipient;
  final _amountCtrl = TextEditingController(text: '200');

  static const _steps = ['Amount', 'Recipient', 'Confirm', 'Done'];

  static const _destCountries = [
    {'country': 'Pakistan',      'flag': '🇵🇰', 'currency': 'PKR', 'symbol': 'Rs'},
    {'country': 'United Kingdom','flag': '🇬🇧', 'currency': 'GBP', 'symbol': '£'},
    {'country': 'United States', 'flag': '🇺🇸', 'currency': 'USD', 'symbol': '\$'},
    {'country': 'Eurozone',      'flag': '🇪🇺', 'currency': 'EUR', 'symbol': '€'},
    {'country': 'UAE',           'flag': '🇦🇪', 'currency': 'AED', 'symbol': 'AED'},
    {'country': 'Saudi Arabia',  'flag': '🇸🇦', 'currency': 'SAR', 'symbol': 'SAR'},
  ];

  @override
  void dispose() {
    _amountCtrl.dispose();
    super.dispose();
  }

  CurrencyModel get _fc =>
      CurrencyModel.sendCurrencies.firstWhere((c) => c.code == _fromCurrency);

  String get _amount => _amountCtrl.text.isEmpty ? '0' : _amountCtrl.text;

  Map<String, dynamic> get _destInfo =>
      _destCountries.firstWhere((d) => d['country'] == _toCountry, orElse: () => _destCountries.first);

  String get _convertedAmount {
    final fromRate = AppConstants.fxRates[_fromCurrency] ?? 1.0;
    final toRate = AppConstants.fxRates[_toCurrency];
    final parsed = double.tryParse(_amount) ?? 0;
    if (_toCurrency == 'PKR' || toRate == null) {
      return _formatNumber((parsed * fromRate).round());
    }
    return (parsed * fromRate / toRate).toStringAsFixed(2);
  }

  String get _pkrAmount => _convertedAmount;

  String _formatNumber(int n) {
    final s = n.toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  void _next() {
    if (_step == 1 && _recipient == null) return;
    if (_step < _steps.length - 1) setState(() => _step++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          BackHeader(
            title: _step == 3 ? 'Transfer Complete' : 'Send Money',
            subtitle: _step == 3 ? 'Your transfer is on its way' : 'Zero fees · Transparent FX rates',
            onBack: _step > 0 ? () => setState(() => _step--) : () => widget.onNav('home'),
          ),
          if (_step < 3)
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: ProgressBarWidget(steps: _steps, current: _step),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20, _step == 3 ? 20 : 8, 20, 24),
              child: _buildStep(),
            ),
          ),
          if (_step < 3)
            BottomActionBar(
              child: TealButton(
                text: _step == 2 ? 'Confirm & Send →' : 'Continue →',
                onTap: (_step == 1 && _recipient == null) ? null : _next,
                opacity: (_step == 1 && _recipient == null) ? 0.45 : 1.0,
              ),
            ),
          if (_step == 3)
            BottomActionBar(
              child: TealButton(text: 'Back to Home', onTap: () => widget.onNav('home')),
            ),
        ],
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0: return _buildAmountStep();
      case 1: return _buildRecipientStep();
      case 2: return _buildConfirmStep();
      case 3: return _buildDoneStep();
      default: return const SizedBox();
    }
  }

  Widget _buildAmountStep() {
    final fee = AppConstants.fxFees[_fromCurrency] ?? '£1.49';
    final delivery = AppConstants.deliveryTimes[_fromCurrency] ?? 'Instant ⚡';

    return Column(
      children: [
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('YOU SEND', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3, letterSpacing: 0.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(10), boxShadow: AppColors.shadow),
                          child: Row(children: [
                            Text(_fc.flag, style: const TextStyle(fontSize: 16)),
                            const SizedBox(width: 6),
                            Text(_fromCurrency, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                            const SizedBox(width: 4),
                            const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.grey3),
                          ]),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _amountCtrl,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
                            textAlign: TextAlign.right,
                            style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.5),
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              fillColor: Colors.transparent,
                              filled: false,
                              isDense: true,
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Balance: ${_fc.symbol} ${_fc.amount}', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              Center(
                child: Container(
                  width: 34, height: 34,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.teal),
                  alignment: Alignment.center,
                  child: const Icon(Icons.arrow_downward_rounded, size: 16, color: Colors.white),
                ),
              ),
              const SizedBox(height: 6),
              Text('RECIPIENT GETS', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3, letterSpacing: 0.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _showCountryPicker(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(10), boxShadow: AppColors.shadow),
                            child: Row(children: [
                              Text(_destInfo['flag'] as String, style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 6),
                              Text(_toCurrency, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                              const SizedBox(width: 4),
                              const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.grey3),
                            ]),
                          ),
                        ),
                        const Spacer(),
                        Text('${_destInfo['symbol']} $_convertedAmount', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.teal, letterSpacing: -0.5)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(children: [
                      const Icon(Icons.location_on_outlined, size: 12, color: AppColors.teal),
                      const SizedBox(width: 4),
                      Text(_toCountry, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal, fontWeight: FontWeight.w600)),
                      const Spacer(),
                      Text('1 $_fromCurrency = ${_destInfo['symbol']} ${_toCurrency == 'PKR' ? AppConstants.fxRates[_fromCurrency] : ((AppConstants.fxRates[_fromCurrency] ?? 1) / (AppConstants.fxRates[_toCurrency] ?? 1)).toStringAsFixed(4)}', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal, fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Quick amount buttons
        Row(
          children: [50, 100, 200, 500].map((a) {
            final selected = _amount == a.toString();
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  _amountCtrl.text = a.toString();
                  setState(() {});
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: EdgeInsets.only(right: a < 500 ? 8 : 0),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.teal : AppColors.white,
                    border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text('${_fc.symbol}$a', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: selected ? AppColors.white : AppColors.black)),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),

        // Fee/delivery info
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Fee', style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3)),
                Text(fee, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.amber)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                Text('Delivery', style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3)),
                Text(delivery, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.green)),
              ]),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                Text('Rate lock', style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3)),
                Text('15 min 🔒', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2)),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Currency selector
        Text('SEND FROM', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 8),
        Row(
          children: CurrencyModel.sendCurrencies.map((c) {
            final selected = _fromCurrency == c.code;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _fromCurrency = c.code),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  margin: CurrencyModel.sendCurrencies.last.code != c.code ? const EdgeInsets.only(right: 8) : EdgeInsets.zero,
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.teal : AppColors.white,
                    border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(children: [
                    Text(c.flag, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 2),
                    Text(c.code, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: FontWeight.w700, color: selected ? AppColors.white : AppColors.black)),
                  ]),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildRecipientStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Search bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.grey6, border: Border.all(color: AppColors.grey4, width: 1.5), borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            const Icon(Icons.search_rounded, size: 18, color: AppColors.grey4),
            const SizedBox(width: 8),
            Text('Search recipients...', style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4)),
          ]),
        ),
        const SizedBox(height: 16),

        Text('Recent Recipients', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black)),
        const SizedBox(height: 10),
        ...RecipientModel.defaults.map((r) {
          final selected = _recipient?.name == r.name;
          return GestureDetector(
            onTap: () => setState(() => _recipient = _recipient?.name == r.name ? null : r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : Colors.transparent, width: 1.5),
                borderRadius: BorderRadius.circular(20),
                boxShadow: selected ? null : AppColors.shadow,
              ),
              child: Row(
                children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: selected ? AppColors.teal : AppColors.tealBgMid, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: Text(r.initials, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w800, color: selected ? AppColors.white : AppColors.teal)),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(r.name, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                        Text(r.bank, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3)),
                        Text(r.handle, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.teal, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text(r.flag, style: const TextStyle(fontSize: 18)),
                    if (selected) ...[
                      const SizedBox(height: 4),
                      Container(
                        width: 22, height: 22,
                        decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.teal),
                        alignment: Alignment.center,
                        child: const Icon(Icons.check_rounded, size: 14, color: Colors.white),
                      ),
                    ],
                  ]),
                ],
              ),
            ),
          );
        }),

        // Add new recipient
        GestureDetector(
          onTap: () => _showAddRecipient(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.grey4, width: 1.5),
            ),
            child: Row(
              children: [
                Container(
                  width: 42, height: 42,
                  decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
                  alignment: Alignment.center,
                  child: const Icon(Icons.add_rounded, size: 22, color: AppColors.teal),
                ),
                const SizedBox(width: 12),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('New Recipient', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                  Text('Add bank account or @smartlyy handle', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildConfirmStep() {
    final fee = AppConstants.fxFees[_fromCurrency] ?? '£1.49';
    final delivery = AppConstants.deliveryTimes[_fromCurrency] ?? 'Instant ⚡';

    return Column(
      children: [
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Center(
                child: Column(children: [
                  Text("You're sending", style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
                  const SizedBox(height: 4),
                  Text('${_fc.symbol} $_amount', style: GoogleFonts.dmSans(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.8)),
                ]),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
                child: Center(
                  child: Column(children: [
                    Text('Recipient gets', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
                    const SizedBox(height: 3),
                    Text('${_destInfo['symbol']} $_convertedAmount', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.teal)),
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              ...[
                ['Recipient', _recipient?.name ?? '—'],
                ['Bank',      _recipient?.bank ?? '—'],
                ['Country',   '$_toCountry ($_toCurrency)'],
                ['Rate',      '1 $_fromCurrency = ${_destInfo['symbol']} ${_toCurrency == 'PKR' ? AppConstants.fxRates[_fromCurrency] : ((AppConstants.fxRates[_fromCurrency] ?? 1) / (AppConstants.fxRates[_toCurrency] ?? 1)).toStringAsFixed(4)}'],
                ['Fee',       fee],
                ['Delivery',  delivery],
              ].map((row) => Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                decoration: BoxDecoration(border: Border(top: BorderSide(color: AppColors.grey5))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(row[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                    Flexible(child: Text(row[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black), textAlign: TextAlign.right)),
                  ],
                ),
              )),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: Text('🔒 Protected by Smartlyy Secure Transfer™ · Rate locked 15 mins', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
        ),
      ],
    );
  }

  Widget _buildDoneStep() {
    return Column(
      children: [
        Center(
          child: Column(
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.5, end: 1.0),
                duration: const Duration(milliseconds: 600),
                curve: Curves.elasticOut,
                builder: (_, v, child) => Transform.scale(scale: v, child: child),
                child: Container(
                  width: 80, height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.greenBg,
                    boxShadow: [BoxShadow(color: const Color(0x4022C55E), blurRadius: 28, offset: const Offset(0, 8))],
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.check_rounded, size: 38, color: AppColors.green),
                ),
              ),
              const SizedBox(height: 16),
              Text('Transfer Sent!', style: GoogleFonts.dmSans(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 6),
              Text('${_fc.symbol}$_amount → ${_destInfo['symbol']} $_convertedAmount\nto ${_recipient?.name ?? 'recipient'} · $_toCountry', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3), textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 20),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ['Reference', 'TXN-2026-049821'],
              ['Amount',    '${_fc.symbol} $_amount'],
              ['Received',  'Rs $_pkrAmount'],
              ['To',        _recipient?.name ?? '—'],
              ['Status',    'Completed ✓'],
              ['Time',      'Just now'],
            ].asMap().entries.map((e) {
              final isLast = e.key == 5;
              final isStatus = e.key == 4;
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                    Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: isStatus ? AppColors.green : AppColors.black)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        TealButton(
          text: 'Send Again',
          onTap: () => setState(() {
            _step = 0;
            _recipient = null;
            _amountCtrl.text = '200';
          }),
          outline: true,
        ),
      ],
    );
  }

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Select Destination', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 14),
            ..._destCountries.map((d) {
              final selected = d['country'] == _toCountry;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _toCountry = d['country'] as String;
                    _toCurrency = d['currency'] as String;
                  });
                  Navigator.pop(context);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.tealBg : AppColors.grey6,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: selected ? AppColors.teal : Colors.transparent, width: 1.5),
                  ),
                  child: Row(children: [
                    Text(d['flag'] as String, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(d['country'] as String, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                      Text(d['currency'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                    ])),
                    if (selected) const Icon(Icons.check_circle_rounded, color: AppColors.teal, size: 20),
                  ]),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showAddRecipient() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text('New Recipient', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 16),
              _inputField('Full Name', 'e.g. Ali Khan'),
              const SizedBox(height: 10),
              _inputField('Bank Name', 'e.g. HBL, Meezan, Allied'),
              const SizedBox(height: 10),
              _inputField('Account / IBAN', 'PK36MZNB0000001123456702'),
              const SizedBox(height: 10),
              _inputField('Smartlyy Handle (optional)', '@username', required: false),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(16)),
                  child: Center(child: Text('Save Recipient', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(String label, String hint, {bool required = true}) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey4),
        filled: true,
        fillColor: AppColors.grey6,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }
}
