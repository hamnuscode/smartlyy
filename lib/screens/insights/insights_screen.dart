import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';
import '../../widgets/common/app_card.dart';
import '../../widgets/common/bottom_nav_bar.dart';

class InsightsScreen extends StatefulWidget {
  final Function(String) onNav;
  const InsightsScreen({super.key, required this.onNav});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  int _period = 0; // 0=This Month, 1=Last Month, 2=3 Months

  static const _periods = ['This Month', 'Last Month', '3 Months'];

  static const List<Map<String, dynamic>> _data = [
    {'total': '£4,239', 'prev': '£4,821', 'diff': '-12%', 'up': false},
    {'total': '£4,821', 'prev': '£3,972', 'diff': '+21%', 'up': true},
    {'total': '£13,832', 'prev': '£11,590', 'diff': '+19%', 'up': true},
  ];

  static const List<List<List<dynamic>>> _categoriesByPeriod = [
    // This Month
    [
      ['Transfers',  '68%', 0.68, '£2,883', Color(0xFF2A7A6F)],
      ['Bills',      '18%', 0.18, '£763',   Color(0xFF4F46E5)],
      ['Shopping',   '8%',  0.08, '£339',   Color(0xFFF59E0B)],
      ['Transport',  '4%',  0.04, '£170',   Color(0xFF3B82F6)],
      ['Food',       '2%',  0.02, '£84',    Color(0xFF10B981)],
    ],
    // Last Month
    [
      ['Transfers',  '72%', 0.72, '£3,471', Color(0xFF2A7A6F)],
      ['Bills',      '14%', 0.14, '£675',   Color(0xFF4F46E5)],
      ['Shopping',   '9%',  0.09, '£434',   Color(0xFFF59E0B)],
      ['Transport',  '3%',  0.03, '£145',   Color(0xFF3B82F6)],
      ['Food',       '2%',  0.02, '£96',    Color(0xFF10B981)],
    ],
    // 3 Months
    [
      ['Transfers',  '65%', 0.65, '£8,981', Color(0xFF2A7A6F)],
      ['Bills',      '20%', 0.20, '£2,763', Color(0xFF4F46E5)],
      ['Shopping',   '9%',  0.09, '£1,243', Color(0xFFF59E0B)],
      ['Transport',  '4%',  0.04, '£553',   Color(0xFF3B82F6)],
      ['Food',       '2%',  0.02, '£292',   Color(0xFF10B981)],
    ],
  ];

  static const List<List<Map<String, dynamic>>> _barsByPeriod = [
    [
      {'m': 'Jan', 'v': 0.45}, {'m': 'Feb', 'v': 0.62}, {'m': 'Mar', 'v': 0.38},
      {'m': 'Apr', 'v': 0.71}, {'m': 'May', 'v': 0.88}, {'m': 'Jun', 'v': 0.55},
    ],
    [
      {'m': 'Dec', 'v': 0.52}, {'m': 'Jan', 'v': 0.45}, {'m': 'Feb', 'v': 0.62},
      {'m': 'Mar', 'v': 0.38}, {'m': 'Apr', 'v': 0.71}, {'m': 'May', 'v': 0.77},
    ],
    [
      {'m': 'Oct', 'v': 0.60}, {'m': 'Nov', 'v': 0.55}, {'m': 'Dec', 'v': 0.52},
      {'m': 'Jan', 'v': 0.45}, {'m': 'Feb', 'v': 0.62}, {'m': 'Mar', 'v': 0.38},
    ],
  ];

  static const List<Map<String, dynamic>> _goals = [
    {'name': 'Holiday Fund',    'saved': '£800',  'target': '£2,000', 'pct': 0.40, 'icon': '✈️'},
    {'name': 'Emergency Fund',  'saved': '£3,200','target': '£5,000', 'pct': 0.64, 'icon': '🛡'},
    {'name': 'New Laptop',      'saved': '£400',  'target': '£1,200', 'pct': 0.33, 'icon': '💻'},
  ];

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final d = _data[_period];
    return Scaffold(
      backgroundColor: AppColors.grey6,
      body: Column(
        children: [
          Container(
            color: AppColors.white,
            padding: EdgeInsets.fromLTRB(20, top + 10, 20, 12),
            child: Row(
              children: [
                Image.asset('assets/images/IconLogo.png', width: 34, height: 34, fit: BoxFit.contain),
                const SizedBox(width: 8),
                Text('Insights', style: GoogleFonts.dmSans(fontSize: 22, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -0.5)),
                const Spacer(),
                GestureDetector(
                  onTap: () => _showExport(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(10)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.upload_outlined, size: 14, color: AppColors.grey2),
                      const SizedBox(width: 5),
                      Text('Export', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2)),
                    ]),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Period selector
                  Row(
                    children: List.generate(_periods.length, (i) {
                      final active = i == _period;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => _period = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: EdgeInsets.only(right: i < 2 ? 8 : 0),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: active ? AppColors.teal : AppColors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(child: Text(_periods[i], style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: active ? Colors.white : AppColors.grey2))),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),

                  // Summary card
                  AppCard(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('Total Spent', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
                            const SizedBox(height: 4),
                            Text(d['total']!, style: GoogleFonts.dmSans(fontSize: 32, fontWeight: FontWeight.w900, color: AppColors.black, letterSpacing: -1)),
                            const SizedBox(height: 6),
                            Row(children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: (d['up'] as bool) ? AppColors.redBg : AppColors.greenBg,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(d['diff']!, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: (d['up'] as bool) ? AppColors.red2 : AppColors.green)),
                              ),
                              const SizedBox(width: 6),
                              Text('vs ${d['prev']} prev period', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                            ]),
                          ]),
                        ),
                        const Text('📊', style: TextStyle(fontSize: 40)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Monthly bar chart
                  AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('6-Month Trend', style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.black)),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 90,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: _barsByPeriod[_period].asMap().entries.map((e) {
                              final bar = e.value;
                              final isActive = e.key == _barsByPeriod[_period].length - 1;
                              final v = bar['v'] as double;
                              return Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    AnimatedContainer(
                                      duration: Duration(milliseconds: 400 + e.key * 60),
                                      curve: Curves.easeOutCubic,
                                      height: v * 70,
                                      margin: const EdgeInsets.symmetric(horizontal: 4),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: isActive
                                              ? [AppColors.teal, AppColors.tealDark]
                                              : [AppColors.tealBgMid, AppColors.tealBg],
                                        ),
                                        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(bar['m'] as String, style: GoogleFonts.dmSans(fontSize: 10, fontWeight: isActive ? FontWeight.w800 : FontWeight.w500, color: isActive ? AppColors.teal : AppColors.grey3)),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Category breakdown
                  Text('By Category', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.black)),
                  const SizedBox(height: 10),
                  AppCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: _categoriesByPeriod[_period].asMap().entries.map((e) {
                        final cat = e.value;
                        final isLast = e.key == _categoriesByPeriod[_period].length - 1;
                        return Container(
                          padding: EdgeInsets.only(bottom: isLast ? 0 : 14, top: e.key == 0 ? 0 : 14),
                          decoration: isLast ? null : BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.grey5))),
                          child: Column(
                            children: [
                              Row(children: [
                                Container(
                                  width: 34, height: 34,
                                  decoration: BoxDecoration(color: (cat[4] as Color).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                                  alignment: Alignment.center,
                                  child: Text((cat[0] as String).substring(0, 1), style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w800, color: cat[4] as Color)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                                    Text(cat[0] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                                    Text(cat[3] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                                  ]),
                                  const SizedBox(height: 5),
                                  Stack(children: [
                                    Container(height: 5, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(3))),
                                    FractionallySizedBox(
                                      widthFactor: cat[2] as double,
                                      child: Container(height: 5, decoration: BoxDecoration(color: cat[4] as Color, borderRadius: BorderRadius.circular(3))),
                                    ),
                                  ]),
                                ])),
                                const SizedBox(width: 8),
                                Text(cat[1] as String, style: GoogleFonts.dmSans(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.grey3)),
                              ]),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Savings goals
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Savings Goals', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.black)),
                    GestureDetector(
                      onTap: () => _showAddGoal(context),
                      child: Text('+ Add goal', style: GoogleFonts.dmSans(fontSize: 13, color: AppColors.teal, fontWeight: FontWeight.w600)),
                    ),
                  ]),
                  const SizedBox(height: 10),
                  ..._goals.map((g) {
                    final pct = g['pct'] as double;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20), boxShadow: AppColors.shadow),
                      child: Row(children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: AppColors.tealBg, borderRadius: BorderRadius.circular(14)),
                          alignment: Alignment.center,
                          child: Text(g['icon']!, style: const TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                            Text(g['name']!, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                            Text('${(pct * 100).round()}%', style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.teal)),
                          ]),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: pct,
                              backgroundColor: AppColors.grey5,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.teal),
                              minHeight: 6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text('${g['saved']} of ${g['target']}', style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                        ])),
                      ]),
                    );
                  }),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),

          BottomNavBar(active: NavTab.insights, onChanged: (t) => widget.onNav(t.name)),
        ],
      ),
    );
  }

  void _showExport(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      useRootNavigator: false,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            Text('Export Statement', style: GoogleFonts.dmSans(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.black)),
            const SizedBox(height: 4),
            Text('${_periods[_period]} · Hamza Qureshi', style: GoogleFonts.dmSans(fontSize: 12, color: AppColors.grey3)),
            const SizedBox(height: 16),
            ...[
              [Icons.picture_as_pdf_outlined,  'PDF Statement',    'Formatted for printing & sharing',  AppColors.redBg,    AppColors.red2],
              [Icons.table_chart_outlined,     'CSV / Spreadsheet','Raw data for Excel or Google Sheets', AppColors.greenBg,  AppColors.green],
              [Icons.mail_outline_rounded,     'Email to Me',      'Sent to hamza@email.com',            AppColors.tealBg,   AppColors.teal],
            ].map((opt) => GestureDetector(
              onTap: () => Navigator.pop(ctx),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.grey6, borderRadius: BorderRadius.circular(14)),
                child: Row(children: [
                  Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(color: opt[3] as Color, borderRadius: BorderRadius.circular(11)),
                    alignment: Alignment.center,
                    child: Icon(opt[0] as IconData, size: 18, color: opt[4] as Color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(opt[1] as String, style: GoogleFonts.dmSans(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.black)),
                    Text(opt[2] as String, style: GoogleFonts.dmSans(fontSize: 11, color: AppColors.grey3)),
                  ])),
                  const Icon(Icons.chevron_right_rounded, size: 16, color: AppColors.grey4),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }

  void _showAddGoal(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useRootNavigator: false,
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.grey5, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 20),
              Text('New Savings Goal', style: GoogleFonts.dmSans(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.black)),
              const SizedBox(height: 16),
              _fieldLabel('GOAL NAME'),
              const SizedBox(height: 6),
              _textField('e.g. Holiday, Emergency Fund'),
              const SizedBox(height: 12),
              _fieldLabel('TARGET AMOUNT'),
              const SizedBox(height: 6),
              _textField('£ 0.00', isNumber: true),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.pop(ctx),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(color: AppColors.teal, borderRadius: BorderRadius.circular(16)),
                  child: Center(child: Text('Create Goal', style: GoogleFonts.dmSans(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white))),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String t) => Text(t, style: GoogleFonts.dmSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.grey2, letterSpacing: 0.3));

  Widget _textField(String hint, {bool isNumber = false}) {
    return TextField(
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.dmSans(fontSize: 14, color: AppColors.grey4),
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
