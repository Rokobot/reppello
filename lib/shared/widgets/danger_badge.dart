import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/enums.dart';
import '../../i18n/strings.g.dart';

class DangerBadge extends StatelessWidget {
  final DangerLevel level;

  const DangerBadge({required this.level, super.key});

  Color get _color => switch (level) {
        DangerLevel.low => AppColors.accentPrimary,
        DangerLevel.medium => const Color(0xFFD29922),
        DangerLevel.high => AppColors.danger,
      };

  IconData get _icon => switch (level) {
        DangerLevel.low => Icons.shield_outlined,
        DangerLevel.medium => Icons.warning_amber_outlined,
        DangerLevel.high => Icons.dangerous_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final t = context.t.detail;
    final label = switch (level) {
      DangerLevel.low => t.dangerLow,
      DangerLevel.medium => t.dangerMedium,
      DangerLevel.high => t.dangerHigh,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: _color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, size: 12, color: _color),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _color,
            ),
          ),
        ],
      ),
    );
  }
}
