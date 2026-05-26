import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../constants/app_constants.dart';
import '../../models/currency_model.dart';
import '../../models/recipient_model.dart';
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
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  static const _steps = ['Amount', 'Recipient', 'Confirm', 'Done'];

  static const _destCountries = [
    {'country': 'Pakistan',       'code': 'PK', 'currency': 'PKR', 'symbol': 'Rs'},
    {'country': 'United Kingdom', 'code': 'GB', 'currency': 'GBP', 'symbol': '£'},
    {'country': 'United States',  'code': 'US', 'currency': 'USD', 'symbol': '\$'},
    {'country': 'Eurozone',       'code': 'EU', 'currency': 'EUR', 'symbol': '€'},
    {'country': 'UAE',            'code': 'AE', 'currency': 'AED', 'symbol': 'AED'},
    {'country': 'Saudi Arabia',   'code': 'SA', 'currency': 'SAR', 'symbol': 'SAR'},
  ];

  @override
  void dispose() {
    _amountCtrl.dispose();
    _searchCtrl.dispose();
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

  // Small currency/country code chip (replaces emoji flags)
  Widget _codeChip(String code, {Color? bg, Color? fg}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: (bg ?? AppColors.teal).withOpacity(0.14),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        code,
        style: GoogleFonts.dmSans(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: fg ?? AppColors.teal,
          letterSpacing: 0.2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          // Header — same as all other screens
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(16, topPad, 16, 0),
            child: Row(
              children: [
                Image.asset('assets/images/Logo2.png', height: 72, fit: BoxFit.contain),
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
              ],
            ),
          ),

          // Progress bar
          if (_step < 3)
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
              child: ProgressBarWidget(steps: _steps, current: _step),
            ),

          if (_step == 3)
            Expanded(child: _buildDoneScreen())
          else
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: _buildStep(),
              ),
            ),

          // Action button (steps 0–2 only)
          if (_step < 3)
            BottomActionBar(
              extraBottomPadding: 76,
              child: TealButton(
                text: _step == 2 ? 'Confirm & Send' : 'Continue',
                onTap: (_step == 1 && _recipient == null) ? null : _next,
                opacity: (_step == 1 && _recipient == null) ? 0.45 : 1.0,
              ),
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
    final delivery = (AppConstants.deliveryTimes[_fromCurrency] ?? 'Instant').replaceAll(' ⚡', '');

    return Column(
      children: [
        AppCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('YOU SEND', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3, letterSpacing: 0.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              // Currency selector row
              Row(
                children: [
                  GestureDetector(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.grey5)),
                      child: Row(children: [
                        _codeChip(_fromCurrency),
                        const SizedBox(width: 6),
                        Text(_fromCurrency, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                        const SizedBox(width: 4),
                        const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.grey3),
                      ]),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _amountCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}'))],
                      textAlign: TextAlign.right,
                      style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.5),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: AppColors.grey6,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.teal, width: 2)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        isDense: true,
                        prefixText: '${_fc.symbol} ',
                        prefixStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey3, fontWeight: FontWeight.w600),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text('Balance: ${_fc.symbol} ${_fc.amount}', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  width: 30, height: 30,
                  decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.teal),
                  alignment: Alignment.center,
                  child: const Icon(Icons.arrow_downward_rounded, size: 14, color: Colors.white),
                ),
              ),
              const SizedBox(height: 8),
              Text('RECIPIENT GETS', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3, letterSpacing: 0.5, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _showCountryPicker,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(10), boxShadow: AppColors.shadow),
                            child: Row(children: [
                              _codeChip(_toCurrency, bg: AppColors.tealDark, fg: AppColors.tealDark),
                              const SizedBox(width: 6),
                              Text(_toCurrency, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                              const SizedBox(width: 4),
                              const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: AppColors.grey3),
                            ]),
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
                        Text(
                          '1 $_fromCurrency = ${_destInfo['symbol']} ${_toCurrency == 'PKR' ? AppConstants.fxRates[_fromCurrency] : ((AppConstants.fxRates[_fromCurrency] ?? 1) / (AppConstants.fxRates[_toCurrency] ?? 1)).toStringAsFixed(4)}',
                          style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal, fontWeight: FontWeight.w600),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Quick amounts
        Row(
          children: [50, 100, 200, 500].map((a) {
            final selected = _amount == a.toString();
            return Expanded(
              child: GestureDetector(
                onTap: () { _amountCtrl.text = a.toString(); setState(() {}); },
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
        const SizedBox(height: 8),

        // Fee / delivery info
        AppCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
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
                Text('15 min', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2)),
              ]),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Send from
        Text('SEND FROM', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 6),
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
                    Text(c.code.substring(0, 2), style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w900, color: selected ? AppColors.white : AppColors.grey2)),
                    const SizedBox(height: 2),
                    Text(c.code, style: GoogleFonts.dmSans(fontSize: 9, fontWeight: FontWeight.w700, color: selected ? AppColors.white.withOpacity(0.8) : AppColors.grey4)),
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
    final filtered = RecipientModel.defaults.where((r) =>
      _searchQuery.isEmpty ||
      r.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      r.bank.toLowerCase().contains(_searchQuery.toLowerCase()) ||
      r.handle.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _searchCtrl,
          onChanged: (v) => setState(() => _searchQuery = v),
          style: GoogleFonts.dmSans(fontSize: 14, color: AppColors.black),
          decoration: InputDecoration(
            hintText: 'Search recipients...',
            hintStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4),
            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.grey4),
            suffixIcon: _searchQuery.isNotEmpty
              ? GestureDetector(
                  onTap: () { _searchCtrl.clear(); setState(() => _searchQuery = ''); },
                  child: const Icon(Icons.close_rounded, size: 16, color: AppColors.grey4),
                )
              : null,
            filled: true,
            fillColor: AppColors.grey6,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.grey4, width: 1.5)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.teal, width: 1.5)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            isDense: true,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          _searchQuery.isEmpty ? 'Recent Recipients' : 'Results (${filtered.length})',
          style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.black),
        ),
        const SizedBox(height: 10),
        if (filtered.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(child: Text('No recipients found', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3))),
          ),
        ...filtered.map((r) {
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
                    _codeChip(r.currency),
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

        GestureDetector(
          onTap: _showAddRecipient,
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
    final delivery = (AppConstants.deliveryTimes[_fromCurrency] ?? 'Instant').replaceAll(' ⚡', '');

    return Column(
      children: [
        AppCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Center(child: Column(children: [
                Text("You're sending", style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
                const SizedBox(height: 4),
                Text('${_fc.symbol} $_amount', style: GoogleFonts.dmSans(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.8)),
              ])),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
                child: Center(child: Column(children: [
                  Text('Recipient gets', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
                  const SizedBox(height: 3),
                  Text('${_destInfo['symbol']} $_convertedAmount', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.teal)),
                ])),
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
          child: Text('Protected by Smartlyy Secure Transfer — Rate locked 15 mins', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
        ),
      ],
    );
  }

  Widget _buildDoneStep() => const SizedBox(); // unused — replaced by _buildDoneScreen

  Widget _buildDoneScreen() {
    return Column(
      children: [
        // Success hero — centred, no scroll
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.5, end: 1.0),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.elasticOut,
                  builder: (_, v, child) => Transform.scale(scale: v, child: child),
                  child: Container(
                    width: 70, height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.greenBg,
                      boxShadow: [BoxShadow(color: const Color(0x4022C55E), blurRadius: 24, offset: const Offset(0, 6))],
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.check_rounded, size: 34, color: AppColors.green),
                  ),
                ),
                const SizedBox(height: 12),
                Text('Transfer Sent!', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black)),
                const SizedBox(height: 4),
                Text(
                  '${_fc.symbol}$_amount to ${_recipient?.name ?? 'recipient'} · ${_destInfo['symbol']} $_convertedAmount',
                  style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                  child: Column(
                    children: [
                      ['Reference', 'TXN-2026-049821'],
                      ['Amount',    '${_fc.symbol} $_amount'],
                      ['Received',  '${_destInfo['symbol']} $_pkrAmount'],
                      ['To',        _recipient?.name ?? '—'],
                      ['Status',    'Completed'],
                      ['Time',      'Just now'],
                    ].asMap().entries.map((e) {
                      final isLast = e.key == 5;
                      final isStatus = e.key == 4;
                      return Container(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                            Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: isStatus ? AppColors.green : AppColors.black)),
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

        // Both action buttons — no scroll needed
        Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.of(context).padding.bottom + 88),
          child: Column(
            children: [
              TealButton(
                text: 'Send Again',
                onTap: () => setState(() { _step = 0; _recipient = null; _amountCtrl.text = '200'; }),
                outline: true,
              ),
              const SizedBox(height: 10),
              TealButton(
                text: 'Back to Home',
                onTap: () => widget.onNav('home'),
              ),
            ],
          ),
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
                  setState(() { _toCountry = d['country'] as String; _toCurrency = d['currency'] as String; });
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
                    _codeChip(d['code'] as String, bg: AppColors.tealDark, fg: AppColors.tealDark),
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
    String selectedCountry = _toCountry;
    String selectedCurrency = _toCurrency;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final destInfo = _destCountries.firstWhere(
            (d) => d['country'] == selectedCountry, orElse: () => _destCountries.first,
          );

          void pickCountry() {
            showModalBottomSheet(
              context: ctx,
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
                    Text('Select Country', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
                    const SizedBox(height: 14),
                    ..._destCountries.map((d) {
                      final sel = d['country'] == selectedCountry;
                      return GestureDetector(
                        onTap: () {
                          setModalState(() { selectedCountry = d['country'] as String; selectedCurrency = d['currency'] as String; });
                          Navigator.pop(ctx);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: sel ? AppColors.tealBg : AppColors.grey6,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: sel ? AppColors.teal : Colors.transparent, width: 1.5),
                          ),
                          child: Row(children: [
                            _codeChip(d['code'] as String, bg: AppColors.tealDark, fg: AppColors.tealDark),
                            const SizedBox(width: 12),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(d['country'] as String, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                              Text(d['currency'] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                            ])),
                            if (sel) const Icon(Icons.check_circle_rounded, color: AppColors.teal, size: 20),
                          ]),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          }

          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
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
                  const SizedBox(height: 10),
                  Text('COUNTRY & CURRENCY', style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3, letterSpacing: 0.4)),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: pickCountry,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: AppColors.grey6,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.grey4, width: 1.5),
                      ),
                      child: Row(children: [
                        _codeChip(destInfo['code'] as String, bg: AppColors.tealDark, fg: AppColors.tealDark),
                        const SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(selectedCountry, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                          Text(selectedCurrency, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                        ])),
                        const Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.grey3),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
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
          );
        },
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
