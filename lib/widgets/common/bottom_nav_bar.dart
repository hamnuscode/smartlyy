import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

enum NavTab { home, wallet, send, cards, insights }

class BottomNavBar extends StatelessWidget {
  final NavTab active;
  final ValueChanged<NavTab> onChanged;

  const BottomNavBar({
    super.key,
    required this.active,
    required this.onChanged,
  });

  static const _items = [
    (tab: NavTab.home,     icon: '⌂',  label: 'Home'),
    (tab: NavTab.wallet,   icon: '◈',  label: 'Wallet'),
    (tab: NavTab.send,     icon: '↗',  label: 'Send'),
    (tab: NavTab.cards,    icon: '▭',  label: 'Cards'),
    (tab: NavTab.insights, icon: '↑↓', label: 'Insights'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey5, width: 1)),
      ),
      padding: EdgeInsets.only(
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: Row(
        children: _items.map((item) {
          final isActive = item.tab == active;
          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onChanged(item.tab),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 40,
                    height: 30,
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.tealBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      item.icon,
                      style: TextStyle(
                        fontSize: 16,
                        color: isActive ? AppColors.teal : AppColors.grey4,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item.label,
                    style: GoogleFonts.dmSans(
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive ? AppColors.teal : AppColors.grey4,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
