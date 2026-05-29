import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/hz_formatter.dart';
import '../../../data/models/hz_frequency.dart';
import '../../../core/utils/local_translations.dart';


class FrequencyBarsSection extends StatefulWidget {
  final List<HzFrequency> frequencies;

  const FrequencyBarsSection({required this.frequencies, super.key});

  @override
  State<FrequencyBarsSection> createState() => _FrequencyBarsSectionState();
}

class _FrequencyBarsSectionState extends State<FrequencyBarsSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    final count = widget.frequencies.length;
    const barDurationMs = 600;
    const staggerMs = 100;
    final totalMs = barDurationMs + (count - 1) * staggerMs;

    _controller = AnimationController(
      duration: Duration(milliseconds: totalMs),
      vsync: this,
    );

    _animations = List.generate(count, (i) {
      final start = (i * staggerMs) / totalMs;
      final end = (i * staggerMs + barDurationMs) / totalMs;
      return Tween<double>(
        begin: 0.0,
        end: widget.frequencies[i].effectLevel,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(start, end.clamp(0.0, 1.0), curve: Curves.easeOutCubic),
      ));
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.frequencies.length, (i) {
        return AnimatedBuilder(
          animation: _animations[i],
          builder: (context, child) => HzFrequencyBar(
            frequency: widget.frequencies[i],
            animatedEffectLevel: _animations[i].value,
          ),
        );
      }),
    );
  }
}

class HzFrequencyBar extends StatelessWidget {
  final HzFrequency frequency;
  final double animatedEffectLevel;

  const HzFrequencyBar({
    required this.frequency,
    required this.animatedEffectLevel,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _BarHeader(frequency: frequency),
          const SizedBox(height: 8),
          _Bar(effectLevel: animatedEffectLevel),
        ],
      ),
    );
  }
}

class _BarHeader extends StatelessWidget {
  final HzFrequency frequency;
  const _BarHeader({required this.frequency});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          LocalTranslations.translateFrequencyLabel(context, frequency.label),
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          HzFormatter.formatRange(frequency.minHz, frequency.maxHz),
          style: GoogleFonts.spaceGrotesk(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.accentPrimary,
          ),
        ),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  final double effectLevel;
  const _Bar({required this.effectLevel});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            Container(
              width: constraints.maxWidth,
              height: 8,
              decoration: BoxDecoration(
                color: AppColors.backgroundSurface,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: AppColors.borderSubtle),
              ),
            ),
            Container(
              width: constraints.maxWidth * effectLevel,
              height: 8,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.accentPrimary.withValues(alpha: 0.7),
                    AppColors.accentPrimary,
                  ],
                ),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ],
        );
      },
    );
  }
}
