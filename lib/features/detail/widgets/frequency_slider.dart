import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

/// A fully free horizontal Hz slider — range 0 to 25 000 Hz.
/// Displays current frequency label and updates live on drag.
class HzSlider extends StatefulWidget {
  final int hz;
  final ValueChanged<int> onChanged;

  const HzSlider({
    required this.hz,
    required this.onChanged,
    super.key,
  });

  @override
  State<HzSlider> createState() => _HzSliderState();
}

class _HzSliderState extends State<HzSlider> {
  static const int _min = 1;
  static const int _max = 20000;

  double get _value => (widget.hz - _min) / (_max - _min);

  String _label(int hz) {
    if (hz >= 1000) {
      final k = hz / 1000;
      return k == k.truncateToDouble()
          ? '${k.toInt()}kHz'
          : '${k.toStringAsFixed(1)}kHz';
    }
    return '${hz}Hz';
  }

  void _updateFromRatio(double ratio, double width) {
    final clamped = ratio.clamp(0.0, 1.0);
    final hz = (_min + clamped * (_max - _min)).round();
    HapticFeedback.selectionClick();
    widget.onChanged(hz);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label row
        Row(
          children: [
            const Icon(Icons.graphic_eq_rounded,
                size: 14, color: AppColors.accentPrimary),
            const SizedBox(width: 6),
            Text(
              'Tezlik',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textMuted,
              ),
            ),
            const Spacer(),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 120),
              child: Text(
                _label(widget.hz),
                key: ValueKey(widget.hz),
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.accentPrimary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Slider track
        LayoutBuilder(builder: (context, constraints) {
          final totalWidth = constraints.maxWidth;
          return GestureDetector(
            onHorizontalDragUpdate: (d) {
              final box = context.findRenderObject() as RenderBox?;
              if (box == null) return;
              final local = box.globalToLocal(d.globalPosition);
              _updateFromRatio(local.dx / totalWidth, totalWidth);
            },
            onTapDown: (d) {
              _updateFromRatio(d.localPosition.dx / totalWidth, totalWidth);
            },
            child: SizedBox(
              height: 36,
              child: Stack(
                alignment: Alignment.centerLeft,
                children: [
                  // Track bg
                  Container(
                    height: 6,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundCard,
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(color: AppColors.borderSubtle),
                    ),
                  ),
                  // Filled portion
                  FractionallySizedBox(
                    widthFactor: _value,
                    child: Container(
                      height: 6,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF388BFD),
                            AppColors.accentPrimary,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  // Thumb
                  Positioned(
                    left: (_value * totalWidth - 14).clamp(0, totalWidth - 28),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentPrimary,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.accentPrimary.withValues(alpha: 0.4),
                            blurRadius: 10,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.drag_indicator_rounded,
                        color: Colors.white,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
        // Min/max labels
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('1Hz',
                  style: GoogleFonts.inter(
                      fontSize: 10, color: AppColors.textMuted)),
              Text('20kHz',
                  style: GoogleFonts.inter(
                      fontSize: 10, color: AppColors.textMuted)),
            ],
          ),
        ),
      ],
    );
  }
}
