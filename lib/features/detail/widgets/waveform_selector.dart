import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/audio_service.dart';

class WaveformSelector extends StatelessWidget {
  final WaveformType selectedType;
  final ValueChanged<WaveformType> onSelected;

  const WaveformSelector({
    required this.selectedType,
    required this.onSelected,
    super.key,
  });

  IconData _getIcon(WaveformType type) {
    return switch (type) {
      WaveformType.sine => Icons.waves_rounded,
      WaveformType.square => Icons.crop_square_rounded,
      WaveformType.triangle => Icons.change_history_rounded,
      WaveformType.sawtooth => Icons.show_chart_rounded,
    };
  }

  String _getLabel(WaveformType type) {
    return switch (type) {
      WaveformType.sine => 'Sine',
      WaveformType.square => 'Square',
      WaveformType.triangle => 'Triangle',
      WaveformType.sawtooth => 'Sawtooth',
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const Icon(
              Icons.waves_rounded,
              size: 14,
              color: AppColors.accentSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              'Dalğa Forması',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Row(
            children: WaveformType.values.map((type) {
              final isSelected = selectedType == type;
              return Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onSelected(type);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: isSelected
                          ? const LinearGradient(
                              colors: [
                                AppColors.accentSecondary,
                                AppColors.accentPrimary,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.accentPrimary.withValues(alpha: 0.3),
                                blurRadius: 8,
                                spreadRadius: 0,
                                offset: const Offset(0, 2),
                              )
                            ]
                          : null,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getIcon(type),
                          size: 16,
                          color: isSelected ? Colors.white : AppColors.textSecondary,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getLabel(type),
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected ? Colors.white : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
