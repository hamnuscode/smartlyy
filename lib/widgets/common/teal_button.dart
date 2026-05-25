import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

class TealButton extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final bool outline;
  final bool small;
  final bool enabled;
  final double opacity;

  const TealButton({
    super.key,
    required this.text,
    this.onTap,
    this.outline = false,
    this.small = false,
    this.enabled = true,
    this.opacity = 1.0,
  });

  @override
  State<TealButton> createState() => _TealButtonState();
}

class _TealButtonState extends State<TealButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.enabled && widget.onTap != null;

    return Opacity(
      opacity: widget.opacity,
      child: GestureDetector(
        onTapDown: isEnabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: isEnabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: isEnabled ? () => setState(() => _pressed = false) : null,
        onTap: isEnabled ? widget.onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: widget.small ? 10 : 15),
          decoration: BoxDecoration(
            color: widget.outline
                ? Colors.transparent
                : (_pressed ? AppColors.tealDark : AppColors.teal),
            border: Border.all(color: AppColors.teal, width: 2),
            borderRadius: BorderRadius.circular(16),
            boxShadow: widget.outline
                ? null
                : (_pressed ? null : AppColors.shadowTeal),
          ),
          child: Center(
            child: Text(
              widget.text,
              style: GoogleFonts.dmSans(
                fontSize: widget.small ? 13 : 15,
                fontWeight: FontWeight.w700,
                color: widget.outline ? AppColors.teal : AppColors.white,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
