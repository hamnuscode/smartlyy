import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/progress_bar_widget.dart';
import '../../widgets/common/app_card.dart';

class FreelancerUnlockScreen extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onDone;

  const FreelancerUnlockScreen({super.key, required this.onBack, required this.onDone});

  @override
  State<FreelancerUnlockScreen> createState() => _FreelancerUnlockScreenState();
}

class _FreelancerUnlockScreenState extends State<FreelancerUnlockScreen> {
  int _step = 0;
  bool? _eligible;
  final Set<String> _docs = {};
  String? _income;
  final Set<String> _platforms = {};

  static const _steps  = ['Eligibility', 'Documents', 'Income', 'Submit'];
  static const _titles = [
    'Are you eligible?',
    'Upload documents',
    'Income & platforms',
    'Review & submit',
  ];
  static const _subs = [
    'USD · GBP · EUR named accounts',
    'Our banking partner requires verification',
    'For compliance purposes',
    'Check your application before sending',
  ];

  static const _docOptions = [
    {'id': 'upwork',   'icon': '🟢', 'label': 'Upwork/Fiverr profile screenshot', 'sub': 'Show your name + earnings'},
    {'id': 'contract', 'icon': '📄', 'label': 'Client contract',                  'sub': 'International client, last 6 months'},
    {'id': 'invoice',  'icon': '🧾', 'label': 'Invoice to international client',   'sub': 'Any invoice you\'ve issued'},
    {'id': 'pseb',     'icon': '🏛', 'label': 'PSEB registration certificate',     'sub': 'Pakistan Software Export Board'},
    {'id': 'bank',     'icon': '🏦', 'label': 'Bank statement with FX credits',    'sub': 'Last 3 months, showing remittances'},
    {'id': 'ntn',      'icon': '📋', 'label': 'NTN certificate',                   'sub': 'IT exports / freelance income category'},
  ];

  bool get _canContinue {
    if (_step == 0) return _eligible != null;
    if (_step == 1) return _docs.isNotEmpty;
    if (_step == 2) return _income != null;
    return true;
  }

  void _next() {
    if (_step < _steps.length - 1) {
      setState(() => _step++);
    } else {
      widget.onDone();
    }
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
            child: Row(
              children: [
                GestureDetector(
                  onTap: _step > 0 ? () => setState(() => _step--) : widget.onBack,
                  child: Container(
                    width: 36, height: 36,
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(10)),
                    alignment: Alignment.center,
                    child: const Icon(Icons.arrow_back_ios_new_rounded, size: 15, color: AppColors.black),
                  ),
                ),
                Expanded(
                  child: Center(
                    child: Image.asset('assets/images/Logo2.png', height: 72),
                  ),
                ),
                const SizedBox(width: 36),
              ],
            ),
          ),
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            child: ProgressBarWidget(steps: _steps, current: _step),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_titles[_step], style: GoogleFonts.dmSans(fontSize: 28, fontWeight: FontWeight.w900, color: AppColors.black)),
                  const SizedBox(height: 4),
                  Text(_subs[_step], style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
                  const SizedBox(height: 24),
                  _buildStep(),
                ],
              ),
            ),
          ),
          BottomActionBar(
            child: TealButton(
              text: _step == _steps.length - 1 ? 'Submit Application ✓' : 'Continue →',
              onTap: _canContinue ? _next : null,
              opacity: _canContinue ? 1.0 : 0.45,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep() {
    switch (_step) {
      case 0: return _buildEligibilityStep();
      case 1: return _buildDocumentsStep();
      case 2: return _buildIncomeStep();
      case 3: return _buildSubmitStep();
      default: return const SizedBox();
    }
  }

  Widget _buildEligibilityStep() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: RichText(
            text: TextSpan(
              style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, height: 1.6),
              children: const [
                TextSpan(text: 'Named USD, GBP and EUR account details (routing, sort code, IBAN) are available to '),
                TextSpan(text: 'verified freelancers and IT exporters', style: TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: '. This is a one-time verification.'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...[
          {'val': true,  'icon': '💼', 'label': 'Yes — I\'m a freelancer / IT exporter',  'sub': 'I receive payments from international clients or platforms'},
          {'val': false, 'icon': '👤', 'label': 'No — I use Smartlyy for personal use',   'sub': 'Family remittances and personal spending'},
        ].map((opt) {
          final selected = _eligible == opt['val'];
          return GestureDetector(
            onTap: () => setState(() => _eligible = opt['val'] as bool),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.tealBgMid : AppColors.grey5,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: Text(opt['icon'] as String, style: const TextStyle(fontSize: 20)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(opt['label'] as String, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                        const SizedBox(height: 2),
                        Text(opt['sub'] as String, style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey2)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 22, height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? AppColors.teal : Colors.transparent,
                      border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: selected ? const Text('✓', style: TextStyle(color: AppColors.white, fontSize: 12)) : null,
                  ),
                ],
              ),
            ),
          );
        }),
        if (_eligible == false) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.amberBg, borderRadius: BorderRadius.circular(14)),
            child: Text(
              'Your wallets work fully — hold, convert and send USD/GBP/EUR. Named account details with routing/IBAN require freelancer verification.',
              style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey1, height: 1.5),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildDocumentsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Our banking partner requires at least one document confirming your freelance activity. Upload what you have.', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2, height: 1.5)),
        const SizedBox(height: 4),
        Text('More documents = faster review', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
        const SizedBox(height: 14),
        ..._docOptions.map((d) {
          final selected = _docs.contains(d['id']);
          return GestureDetector(
            onTap: () => setState(() {
              if (selected) _docs.remove(d['id']); else _docs.add(d['id']!);
            }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Text(d['icon']!, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(d['label']!, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                        Text(d['sub']!, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                      ],
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 22, height: 22,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: selected ? AppColors.teal : Colors.transparent,
                      border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: selected ? const Text('✓', style: TextStyle(color: AppColors.white, fontSize: 11)) : null,
                  ),
                ],
              ),
            ),
          );
        }),
        if (_docs.isNotEmpty) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.grey6,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.tealBgMid, width: 2),
            ),
            child: Column(
              children: [
                const Text('📎', style: TextStyle(fontSize: 24)),
                const SizedBox(height: 6),
                Text('Upload ${_docs.length} selected file${_docs.length > 1 ? 's' : ''}', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.grey1)),
                const SizedBox(height: 2),
                Text('JPG · PNG · PDF · Max 10MB', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildIncomeStep() {
    const incomes = ['Under \$500/month', '\$500 – \$2,000/month', '\$2,000 – \$5,000/month', 'Over \$5,000/month'];
    const platformsList = ['Upwork', 'Fiverr', 'Deel', 'Toptal', 'Direct clients', 'Other'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('EXPECTED MONTHLY FREELANCE INCOME', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 10),
        ...incomes.map((r) {
          final selected = _income == r;
          return GestureDetector(
            onTap: () => setState(() => _income = r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(r, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 20, height: 20,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: selected ? AppColors.teal : Colors.transparent,
                      border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                    ),
                    alignment: Alignment.center,
                    child: selected ? Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.white)) : null,
                  ),
                ],
              ),
            ),
          );
        }),
        const SizedBox(height: 8),
        Text('PRIMARY PLATFORMS', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: platformsList.map((p) {
            final selected = _platforms.contains(p);
            return GestureDetector(
              onTap: () => setState(() {
                if (selected) _platforms.remove(p); else _platforms.add(p);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? AppColors.teal : AppColors.white,
                  border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(p, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: selected ? AppColors.white : AppColors.black)),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSubmitStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review your submission before sending.', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey2)),
        const SizedBox(height: 16),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ['Type', 'Freelancer / IT Exporter'],
              ['Documents', '${_docs.length} uploaded'],
              ['Expected Income', _income ?? '—'],
              ['Platforms', _platforms.isEmpty ? '—' : _platforms.join(', ')],
              ['Accounts', 'USD · GBP · EUR'],
            ].asMap().entries.map((e) {
              final isLast = e.key == 4;
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.value[0], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                    Flexible(child: Text(e.value[1], style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black), textAlign: TextAlign.right)),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('⏱', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 10),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, height: 1.5),
                    children: const [
                      TextSpan(text: 'Review: 1–3 business days.', style: TextStyle(fontWeight: FontWeight.w700)),
                      TextSpan(text: ' We\'ll notify you. We may request more documents if needed.'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
          child: Text(
            'By submitting you confirm all information is accurate. False declarations may result in account closure.',
            style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3, height: 1.5),
          ),
        ),
      ],
    );
  }
}
