import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/back_header.dart';
import '../../widgets/common/bottom_action_bar.dart';
import '../../widgets/common/teal_button.dart';
import '../../widgets/common/progress_bar_widget.dart';
import '../../widgets/common/selection_tile.dart';

class EligibilityScreener extends StatefulWidget {
  final VoidCallback onBack;
  final VoidCallback onDone;

  const EligibilityScreener({super.key, required this.onBack, required this.onDone});

  @override
  State<EligibilityScreener> createState() => _EligibilityScreenerState();
}

class _EligibilityScreenerState extends State<EligibilityScreener> {
  int _step = 0;
  String? _residence;
  String? _nationality;
  final Set<String> _purposes = {};

  static const _steps = ['Residence', 'Nationality', 'Purpose'];
  static const _titles = ['Where do you live?', 'Your nationality', 'How will you use Smartlyy?'];
  static const _subs = [
    'This helps us show the right products',
    'Needed for compliance — takes 30 seconds',
    'Select all that apply',
  ];

  static const _residences = [
    {'flag': '🇬🇧', 'label': 'United Kingdom'},
    {'flag': '🇦🇪', 'label': 'UAE / GCC'},
    {'flag': '🇪🇺', 'label': 'Europe'},
    {'flag': '🇵🇰', 'label': 'Pakistan'},
    {'flag': '🌍', 'label': 'Other country'},
  ];

  static const _nationalities = [
    {'flag': '🇵🇰', 'label': 'Pakistani'},
    {'flag': '🇬🇧', 'label': 'British'},
    {'flag': '🇦🇪', 'label': 'Emirati / GCC'},
    {'flag': '🇪🇺', 'label': 'European'},
    {'flag': '🌍', 'label': 'Other'},
  ];

  static const _purposeOptions = [
    {'icon': '💼', 'label': 'Freelancing / Remote work',  'sub': 'Receive from international clients'},
    {'icon': '👨‍👩‍👧', 'label': 'Family remittance',           'sub': 'Send money home to Pakistan'},
    {'icon': '💰', 'label': 'Multi-currency savings',     'sub': 'Hold USD, GBP, EUR, AED'},
    {'icon': '🛍', 'label': 'International spending',     'sub': 'Online shopping & travel'},
    {'icon': '🏢', 'label': 'Business payments',          'sub': 'Supplier payments & income'},
    {'icon': '🕌', 'label': 'Shariah savings',            'sub': 'Halal profit on PKR balance'},
  ];

  bool get _canContinue {
    if (_step == 0) return _residence != null;
    if (_step == 1) return _nationality != null;
    if (_step == 2) return _purposes.isNotEmpty;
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
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          BackHeader(
            title: _titles[_step],
            subtitle: _subs[_step],
            onBack: _step > 0 ? () => setState(() => _step--) : widget.onBack,
          ),
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
            child: ProgressBarWidget(steps: _steps, current: _step),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: _buildStep(),
            ),
          ),
          BottomActionBar(
            child: TealButton(
              text: _step == 2 ? 'Continue to Identity Verification →' : 'Continue →',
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
      case 0: return _buildResidenceStep();
      case 1: return _buildNationalityStep();
      case 2: return _buildPurposeStep();
      default: return const SizedBox();
    }
  }

  Widget _buildResidenceStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'We ask your residence — not nationality — to determine which products and regulatory framework apply to you.',
          style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3, height: 1.5),
        ),
        const SizedBox(height: 14),
        ..._residences.map((r) => SelectionTile(
          label: r['label']!,
          icon: r['flag'],
          selected: _residence == r['label'],
          onTap: () => setState(() => _residence = r['label']),
        )),
      ],
    );
  }

  Widget _buildNationalityStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Your nationality is used for compliance and identity verification only — it does not restrict which products you can access.',
          style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3, height: 1.4),
        ),
        const SizedBox(height: 14),
        ..._nationalities.map((n) => SelectionTile(
          label: n['label']!,
          icon: n['flag'],
          selected: _nationality == n['label'],
          onTap: () => setState(() => _nationality = n['label']),
        )),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Text(
            '🌍 Multiple nationalities? Select your primary one — you can add others in your profile.',
            style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.teal),
          ),
        ),
      ],
    );
  }

  Widget _buildPurposeStep() {
    final hasFreelancer = _purposes.contains('Freelancing / Remote work');
    return Column(
      children: [
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.1,
          children: _purposeOptions.map((p) {
            final selected = _purposes.contains(p['label']);
            return GestureDetector(
              onTap: () => setState(() {
                if (selected) _purposes.remove(p['label']); else _purposes.add(p['label']!);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: selected ? AppColors.tealBg : AppColors.white,
                  border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p['icon']!, style: const TextStyle(fontSize: 26)),
                    const SizedBox(height: 8),
                    Text(p['label']!, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.black)),
                    const SizedBox(height: 3),
                    Expanded(
                      child: Text(p['sub']!, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3, height: 1.4), maxLines: 2, overflow: TextOverflow.ellipsis),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: selected ? AppColors.teal : Colors.transparent,
                          border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                        ),
                        alignment: Alignment.center,
                        child: selected ? const Text('✓', style: TextStyle(color: AppColors.white, fontSize: 11)) : null,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        if (hasFreelancer) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.amberBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.amber.withOpacity(0.25)),
            ),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey1, height: 1.5),
                children: const [
                  TextSpan(text: '💼 '),
                  TextSpan(text: 'Freelancer path selected', style: TextStyle(fontWeight: FontWeight.w700)),
                  TextSpan(text: ' — after KYC you\'ll be prompted to verify your freelance activity to unlock named USD, GBP & EUR account details.'),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
