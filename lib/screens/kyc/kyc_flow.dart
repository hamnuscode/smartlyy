import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/progress_bar_widget.dart';
import '../../widgets/common/labeled_input_field.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/tag_chip.dart';

class KYCFlow extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onDone;

  const KYCFlow({super.key, required this.onBack, required this.onDone});

  @override
  State<KYCFlow> createState() => _KYCFlowState();
}

class _KYCFlowState extends State<KYCFlow> {
  int _step = 0;
  String? _docType;
  String? _sourceOfFunds;
  String? _monthly;
  String? _pep;
  String? _sanctions;
  String _addressTime = 'Over 1 year';

  static const _steps = ['ID Doc', 'Capture', 'Selfie', 'Address', 'Funds', 'Declare'];
  static const _titles = [
    'Choose ID document', 'Scan your document', 'Selfie verification',
    'Your address', 'Source of funds', 'Final declaration',
  ];
  static const _subs = [
    'Tier 1 verification — takes under 2 minutes',
    'Hold your document up to the camera',
    'Look straight at the camera',
    'Where you currently live',
    'FCA compliance requirement',
    'Standard regulatory question — asked to everyone',
  ];

  static const _docs = [
    {'id': 'nicop',    'flag': '🇵🇰', 'label': 'NICOP',             'sub': 'For overseas Pakistanis — fastest ✓', 'badge': 'Recommended'},
    {'id': 'cnic',     'flag': '🇵🇰', 'label': 'CNIC',              'sub': 'Pakistani National Identity Card',   'badge': ''},
    {'id': 'passport', 'flag': '📘',  'label': 'Passport',          'sub': 'Any nationality',                    'badge': ''},
    {'id': 'ukdl',     'flag': '🇬🇧', 'label': 'UK Driving Licence','sub': 'Full or provisional',               'badge': ''},
    {'id': 'brp',      'flag': '🇬🇧', 'label': 'BRP',               'sub': 'Biometric Residence Permit',        'badge': ''},
  ];

  static const _funds = [
    'Employment (salary)', 'Business income / self-employed', 'Freelancing / remote work',
    'Investments / savings', 'Property income', 'Family support / gifts',
    'Student / scholarship', 'Pension / retirement',
  ];

  static const _monthlyRanges = ['Under £500', '£500 – £2,000', '£2,000 – £5,000', 'Over £5,000'];

  bool get _canContinue {
    if (_step == 0) return _docType != null;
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
                  Text(_titles[_step], style: GoogleFonts.dmSans(fontSize: 24, fontWeight: FontWeight.w900, color: AppColors.black)),
                  const SizedBox(height: 3),
                  Text(_subs[_step], style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                  const SizedBox(height: 16),
                  _buildStep(),
                ],
              ),
            ),
          ),
          BottomActionBar(
            child: TealButton(
              text: _step == _steps.length - 1 ? 'Submit for Verification →' : 'Continue →',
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
      case 0: return _buildDocSelect();
      case 1: return _buildCapture();
      case 2: return _buildSelfie();
      case 3: return _buildAddress();
      case 4: return _buildFunds();
      case 5: return _buildDeclarations();
      default: return const SizedBox();
    }
  }

  Widget _buildDocSelect() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: Text(
            '🔒 Your documents are encrypted end-to-end and used only for identity verification. We never share them.',
            style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal),
          ),
        ),
        const SizedBox(height: 14),
        ..._docs.map((d) {
          final selected = _docType == d['id'];
          return GestureDetector(
            onTap: () => setState(() => _docType = d['id']),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Text(d['flag']!, style: const TextStyle(fontSize: 26)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Text(d['label']!, style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
                          if (d['badge']!.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            TagChip(text: d['badge']!, color: AppColors.green),
                          ],
                        ]),
                        const SizedBox(height: 2),
                        Text(d['sub']!, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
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
      ],
    );
  }

  Widget _buildCapture() {
    final isPassport = _docType == 'passport';
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.grey6,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.tealBgMid, width: 2, style: BorderStyle.solid),
          ),
          child: Column(
            children: [
              const Text('📄', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 10),
              Text('Tap to scan front side', style: GoogleFonts.dmSans(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.black)),
              const SizedBox(height: 4),
              Text(isPassport ? 'Open to main photo page' : 'Front side of card', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(12)),
                child: Text('Open Camera', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.white)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.grey6,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.grey4, width: 2),
          ),
          child: Column(children: [
            const Text('📄', style: TextStyle(fontSize: 36)),
            const SizedBox(height: 8),
            Text(isPassport ? 'No back side needed' : 'Tap to scan back side', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.grey3)),
          ]),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
          child: Text('💡 Tips: Good lighting · Hold steady · All 4 corners visible · No glare', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
        ),
        const SizedBox(height: 10),
        Center(
          child: RichText(
            text: TextSpan(style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3), children: [
              const TextSpan(text: 'Prefer to upload? '),
              TextSpan(text: 'Choose from gallery', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal, fontWeight: FontWeight.w600)),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildSelfie() {
    return Column(
      children: [
        const _FaceIDScanner(),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            [Icons.wb_sunny_outlined,      'Good lighting'],
            [Icons.face_outlined,          'Face centred'],
            [Icons.remove_red_eye_outlined,'Eyes open'],
          ].map((item) =>
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(item[0] as IconData, size: 12, color: AppColors.green),
                const SizedBox(width: 3),
                Text(item[1] as String, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.green, fontWeight: FontWeight.w600)),
              ]),
            )
          ).toList(),
        ),
        const SizedBox(height: 20),
        AppCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Liveness check', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
              const SizedBox(height: 10),
              ...['Look straight ahead', 'Slowly turn left', 'Slowly turn right', 'Smile naturally'].asMap().entries.map((e) {
                final done = e.key < 2;
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  decoration: e.key < 3 ? BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))) : null,
                  child: Row(
                    children: [
                      Container(
                        width: 22, height: 22,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: done ? AppColors.greenBg : AppColors.grey5,
                          border: Border.all(color: done ? AppColors.green : AppColors.grey4, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: Text(done ? '✓' : '${e.key + 1}', style: TextStyle(fontSize: 11, color: done ? AppColors.green : AppColors.grey3, fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(width: 10),
                      Text(e.value, style: GoogleFonts.dmSans(fontSize: 13, color: done ? AppColors.grey1 : AppColors.grey3)),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Text('🧕 You don\'t need to remove any head covering. Please ensure your face is clearly visible.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal)),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
          child: Text('Powered by Onfido · Bank-grade identity verification', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
        ),
      ],
    );
  }

  Widget _buildAddress() {
    return Column(
      children: [
        const LabeledInputField(label: 'Current Address', placeholder: 'Start typing postcode or street…', value: '14 Marina Walk, London', prefixIcon: '📍'),
        const LabeledInputField(label: 'City', placeholder: 'City', value: 'London'),
        Row(
          children: [
            Expanded(child: Padding(
              padding: const EdgeInsets.only(right: 5),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('POSTCODE', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
                const SizedBox(height: 6),
                Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), decoration: BoxDecoration(color: AppColors.grey6, border: Border.all(color: AppColors.grey4, width: 1.5), borderRadius: BorderRadius.circular(14)), child: Text('E14 5AB', style: GoogleFonts.dmSans(fontSize: 15, color: AppColors.black))),
              ]),
            )),
            Expanded(child: Padding(
              padding: const EdgeInsets.only(left: 5),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('COUNTRY', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
                const SizedBox(height: 6),
                Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), decoration: BoxDecoration(color: AppColors.grey6, border: Border.all(color: AppColors.grey4, width: 1.5), borderRadius: BorderRadius.circular(14)), child: Text('🇬🇧 UK', style: GoogleFonts.dmSans(fontSize: 15, color: AppColors.black))),
              ]),
            )),
          ],
        ),
        const SizedBox(height: 14),
        Text('TIME AT THIS ADDRESS', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 8),
        Row(
          children: ['Under 3 months', '3–12 months', 'Over 1 year'].asMap().entries.map((e) {
            final selected = _addressTime == e.value;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _addressTime = e.value),
                child: Container(
                  margin: EdgeInsets.only(right: e.key < 2 ? 8 : 0),
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.tealBg : AppColors.grey6,
                    border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(e.value, textAlign: TextAlign.center, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: selected ? FontWeight.w700 : FontWeight.w500, color: selected ? AppColors.teal : AppColors.grey2)),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.grey6,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.grey4, width: 2),
          ),
          child: Column(
            children: [
              const Text('📎', style: TextStyle(fontSize: 28)),
              const SizedBox(height: 6),
              Text('Upload proof of address', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.grey1)),
              const SizedBox(height: 2),
              Text('Bank statement, utility bill, or council tax — last 3 months', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
              const SizedBox(height: 6),
              Text('Optional for Tier 1 · Required for Tier 2', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFunds() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('This is required by our FCA licence. It helps us understand the nature of your account activity.', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3, height: 1.5)),
        const SizedBox(height: 14),
        Text('PRIMARY SOURCE OF FUNDS', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 8),
        ..._funds.map((f) {
          final selected = _sourceOfFunds == f;
          return GestureDetector(
            onTap: () => setState(() => _sourceOfFunds = f),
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
                  Text(f, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.black)),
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
        Text('EXPECTED MONTHLY ACTIVITY', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3)),
        const SizedBox(height: 8),
        ..._monthlyRanges.map((r) {
          final selected = _monthly == r;
          return GestureDetector(
            onTap: () => setState(() => _monthly = r),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: selected ? AppColors.tealBg : AppColors.white,
                border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(r, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.black)),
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
      ],
    );
  }

  Widget _buildDeclarations() {
    return Column(
      children: [
        // PEP Card
        AppCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Politically Exposed Person (PEP)', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.black)),
              const SizedBox(height: 4),
              Text('Are you, or a close family member, a government official, senior political figure, judge, or military officer?', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey2, height: 1.4)),
              const SizedBox(height: 10),
              Row(
                children: ['Yes', 'No'].map((opt) {
                  final selected = _pep == opt;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _pep = opt),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: EdgeInsets.only(right: opt == 'Yes' ? 8 : 0),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.tealBg : AppColors.grey6,
                          border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(child: Text(opt, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: selected ? AppColors.teal : AppColors.grey2))),
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (_pep == 'Yes') ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(color: AppColors.amberBg, borderRadius: BorderRadius.circular(8)),
                  child: Text('⚠️ Additional review required — this doesn\'t prevent you from opening an account', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.amber)),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),

        // Sanctions Card
        AppCard(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Financial Sanctions', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.black)),
              const SizedBox(height: 4),
              Text('Are you subject to any financial sanctions or legal restrictions on financial transactions?', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey2, height: 1.4)),
              const SizedBox(height: 10),
              Row(
                children: ['Yes', 'No'].map((opt) {
                  final selected = _sanctions == opt;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _sanctions = opt),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        margin: EdgeInsets.only(right: opt == 'Yes' ? 8 : 0),
                        padding: const EdgeInsets.symmetric(vertical: 9),
                        decoration: BoxDecoration(
                          color: selected ? AppColors.tealBg : AppColors.grey6,
                          border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(child: Text(opt, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: selected ? AppColors.teal : AppColors.grey2))),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(12)),
          child: Text('By continuing you confirm all information is accurate. Providing false information is a criminal offence.', style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3, height: 1.4)),
        ),
      ],
    );
  }
}

// ── Face ID Scanner Widget ────────────────────────────────────────────────────

class _FaceIDScanner extends StatefulWidget {
  const _FaceIDScanner();

  @override
  State<_FaceIDScanner> createState() => _FaceIDScannerState();
}

class _FaceIDScannerState extends State<_FaceIDScanner> with TickerProviderStateMixin {
  late final AnimationController _scanCtrl;
  late final AnimationController _pulseCtrl;
  late final Animation<double> _scanAnim;
  late final Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _scanCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2200))
      ..repeat(reverse: true);
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _scanAnim  = CurvedAnimation(parent: _scanCtrl,  curve: Curves.easeInOut);
    _pulseAnim = CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _scanCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const w = 170.0;
    const h = 210.0;
    const r = 84.0; // oval corner radius

    return AnimatedBuilder(
      animation: Listenable.merge([_scanAnim, _pulseAnim]),
      builder: (_, __) {
        return SizedBox(
          width: w,
          height: h,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Pulsing glow behind the oval
              Container(
                width: w,
                height: h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.teal.withOpacity(0.08 + 0.10 * _pulseAnim.value),
                      blurRadius: 28 + 16 * _pulseAnim.value,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),

              // Dark oval background
              Container(
                width: w,
                height: h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(r),
                  color: const Color(0xFFF0F9F8),
                ),
              ),

              // Face outline (dot-grid style, like Face ID)
              CustomPaint(
                size: const Size(w, h),
                painter: _FaceOutlinePainter(AppColors.teal.withOpacity(0.18)),
              ),

              // Animated scan line
              Positioned(
                top: 20 + _scanAnim.value * (h - 40),
                left: 0,
                right: 0,
                child: Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        AppColors.teal.withOpacity(0.8),
                        AppColors.teal,
                        AppColors.teal.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),

              // Corner brackets (Face ID style)
              CustomPaint(
                size: const Size(w, h),
                painter: _CornerBracketPainter(AppColors.teal),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FaceOutlinePainter extends CustomPainter {
  final Color color;
  _FaceOutlinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Head oval
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy - 4), width: 90, height: 112), paint);

    // Eyes
    final eyePaint = Paint()..color = color..style = PaintingStyle.fill;
    canvas.drawOval(Rect.fromCenter(center: Offset(cx - 20, cy - 14), width: 14, height: 8), eyePaint);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx + 20, cy - 14), width: 14, height: 8), eyePaint);

    // Nose bridge (simple line)
    canvas.drawLine(Offset(cx, cy - 4), Offset(cx, cy + 10), paint);

    // Mouth arc
    final mouthPath = Path();
    mouthPath.moveTo(cx - 16, cy + 20);
    mouthPath.quadraticBezierTo(cx, cy + 34, cx + 16, cy + 20);
    canvas.drawPath(mouthPath, paint);
  }

  @override
  bool shouldRepaint(_FaceOutlinePainter old) => old.color != color;
}

class _CornerBracketPainter extends CustomPainter {
  final Color color;
  _CornerBracketPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    const len = 22.0;  // bracket arm length
    const inset = 10.0; // distance from edge

    final corners = [
      // top-left
      [Offset(inset, inset + len), Offset(inset, inset), Offset(inset + len, inset)],
      // top-right
      [Offset(size.width - inset - len, inset), Offset(size.width - inset, inset), Offset(size.width - inset, inset + len)],
      // bottom-left
      [Offset(inset, size.height - inset - len), Offset(inset, size.height - inset), Offset(inset + len, size.height - inset)],
      // bottom-right
      [Offset(size.width - inset - len, size.height - inset), Offset(size.width - inset, size.height - inset), Offset(size.width - inset, size.height - inset - len)],
    ];

    for (final pts in corners) {
      final path = Path()
        ..moveTo(pts[0].dx, pts[0].dy)
        ..lineTo(pts[1].dx, pts[1].dy)
        ..lineTo(pts[2].dx, pts[2].dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_CornerBracketPainter old) => old.color != color;
}
