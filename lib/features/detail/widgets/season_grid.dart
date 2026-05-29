import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class SeasonGrid extends StatelessWidget {
  final List<int> activeMonths;

  const SeasonGrid({required this.activeMonths, super.key});

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    final labels = [
      tr.months.jan, tr.months.feb, tr.months.mar,
      tr.months.apr, tr.months.may, tr.months.jun,
      tr.months.jul, tr.months.aug, tr.months.sep,
      tr.months.oct, tr.months.nov, tr.months.dec,
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(12, (i) {
        final month = i + 1;
        final isActive = activeMonths.contains(month);
        return _MonthPill(label: labels[i], isActive: isActive);
      }),
    );
  }
}

class _MonthPill extends StatelessWidget {
  final String label;
  final bool isActive;

  const _MonthPill({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.accentPrimary.withValues(alpha: 0.15)
            : AppColors.backgroundSurface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isActive
              ? AppColors.accentPrimary.withValues(alpha: 0.4)
              : AppColors.borderSubtle,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          color: isActive ? AppColors.accentPrimary : AppColors.textMuted,
        ),
      ),
    );
  }
}
