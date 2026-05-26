import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class BottomActionBar extends StatelessWidget {
  final Widget child;
  final double extraBottomPadding;

  const BottomActionBar({
    super.key,
    required this.child,
    this.extraBottomPadding = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12 + extraBottomPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.grey5)),
      ),
      child: child,
    );
  }
}
