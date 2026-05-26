import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

enum NavTab { home, wallet, send, cards, insights }

class _NavItem {
  final NavTab tab;
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const _NavItem(this.tab, this.label, this.icon, this.activeIcon);
}

const _items = [
  _NavItem(NavTab.home,     'Home',     CupertinoIcons.house,           CupertinoIcons.house_fill),
  _NavItem(NavTab.wallet,   'Wallet',   CupertinoIcons.creditcard,       CupertinoIcons.creditcard_fill),
  _NavItem(NavTab.send,     'Send',     CupertinoIcons.paperplane,       CupertinoIcons.paperplane_fill),
  _NavItem(NavTab.cards,    'Cards',    CupertinoIcons.rectangle_stack,  CupertinoIcons.rectangle_stack_fill),
  _NavItem(NavTab.insights, 'Insights', CupertinoIcons.chart_bar,        CupertinoIcons.chart_bar_fill),
];

class GlassNavBar extends StatelessWidget {
  final NavTab active;
  final ValueChanged<NavTab> onChanged;
  final bool collapsed;

  const GlassNavBar({
    super.key,
    required this.active,
    required this.onChanged,
    this.collapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.13),
            blurRadius: 36,
            spreadRadius: -4,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: AppColors.teal.withOpacity(0.06),
            blurRadius: 48,
            spreadRadius: -8,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: collapsed ? 4 : 6,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.82),
              borderRadius: BorderRadius.circular(36),
              border: Border.all(
                color: Colors.white.withOpacity(0.62),
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: _items.map((item) {
                final isActive = item.tab == active;
                return GestureDetector(
                  onTap: () => onChanged(item.tab),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeInOutCubic,
                    padding: EdgeInsets.symmetric(
                      horizontal: collapsed ? 12 : 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: isActive
                          ? AppColors.teal.withOpacity(0.13)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isActive ? item.activeIcon : item.icon,
                          size: 21,
                          color: isActive ? AppColors.teal : AppColors.grey3,
                        ),
                        ClipRect(
                          child: AnimatedAlign(
                            duration: const Duration(milliseconds: 280),
                            curve: Curves.easeInOutCubic,
                            alignment: Alignment.topCenter,
                            heightFactor: collapsed ? 0.0 : 1.0,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 3),
                                Text(
                                  item.label,
                                  style: GoogleFonts.dmSans(
                                    fontSize: 10,
                                    fontWeight: isActive
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isActive
                                        ? AppColors.teal
                                        : AppColors.grey3,
                                    height: 1.0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
