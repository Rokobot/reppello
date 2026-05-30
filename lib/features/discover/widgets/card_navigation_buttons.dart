import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import '../../../core/theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

class CardNavigationButtons extends StatelessWidget {
  final CardSwiperController controller;
  final int currentIndex;
  final int totalCount;

  const CardNavigationButtons({
    required this.controller,
    required this.currentIndex,
    required this.totalCount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _NavButton(
          icon: Icons.arrow_back_rounded,
          onTap: () => controller.undo(),
          enabled: currentIndex > 0,
          tooltip: context.t.nav.previous,
        ),
        const SizedBox(width: 24),
        _IndexIndicator(current: currentIndex, total: totalCount),
        const SizedBox(width: 24),
        _NavButton(
          icon: Icons.arrow_forward_rounded,
          onTap: () => controller.swipe(CardSwiperDirection.right),
          enabled: currentIndex < totalCount - 1,
          tooltip: context.t.nav.next,
        ),
      ],
    );
  }
}

class _NavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;
  final String tooltip;

  const _NavButton({
    required this.icon,
    required this.onTap,
    required this.enabled,
    required this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: enabled
                ? AppColors.backgroundCard
                : AppColors.backgroundSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: enabled
                  ? AppColors.borderSubtle
                  : AppColors.textMuted.withValues(alpha: 0.2),
            ),
          ),
          child: Icon(
            icon,
            color: enabled ? AppColors.textPrimary : AppColors.textMuted,
            size: 22,
          ),
        ),
      ),
    );
  }
}

class _IndexIndicator extends StatelessWidget {
  final int current;
  final int total;

  const _IndexIndicator({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    return Text(
      '${current + 1} / $total',
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
      ),
    );
  }
}
