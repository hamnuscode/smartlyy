import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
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
        ..._nationalities.map((n) => SelectionTile(
          label: n['label']!,
          icon: n['flag'],
          selected: _nationality == n['label'],
          onTap: () => setState(() => _nationality = n['label']),
        )),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(12)),
          child: Text(
            'Multiple nationalities? Select your primary one.',
            style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.teal),
          ),
        ),
      ],
    );
  }

  Widget _buildPurposeStep() {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.55,
      children: _purposeOptions.map((p) {
        final selected = _purposes.contains(p['label']);
        return GestureDetector(
          onTap: () => setState(() {
            if (selected) _purposes.remove(p['label']); else _purposes.add(p['label']!);
          }),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: selected ? AppColors.tealBg : AppColors.white,
              border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(p['icon']!, style: const TextStyle(fontSize: 20)),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 18, height: 18,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        color: selected ? AppColors.teal : Colors.transparent,
                        border: Border.all(color: selected ? AppColors.teal : AppColors.grey4, width: 2),
                      ),
                      alignment: Alignment.center,
                      child: selected ? const Text('✓', style: TextStyle(color: AppColors.white, fontSize: 10)) : null,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(p['label']!, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.black), maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Text(p['sub']!, style: GoogleFonts.dmSans(fontSize: 10, color: AppColors.grey3), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
