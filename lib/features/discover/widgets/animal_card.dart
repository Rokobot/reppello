import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/animal_model.dart';
import '../../../i18n/strings.g.dart';
import '../../../shared/widgets/animal_placeholder.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../core/utils/animal_translations.dart';

class AnimalCard extends StatelessWidget {
  final AnimalModel animal;

  const AnimalCard({required this.animal, super.key});

  @override
  Widget build(BuildContext context) {
    final isAdAnimal = animal.id == 'domestic-cat' ||
        animal.id == 'ant' ||
        animal.id == 'grass-snake' ||
        animal.id == 'domestic-dog';

    return GestureDetector(
      onTap: () => context.push('/detail/${animal.id}'),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.borderSubtle),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ImageArea(animal: animal),
                _InfoArea(animal: animal),
              ],
            ),
          ),
          if (isAdAnimal)
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'ADS',
                  style: GoogleFonts.spaceGrotesk(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ImageArea extends StatelessWidget {
  final AnimalModel animal;
  const _ImageArea({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 60,
      child: Hero(
        tag: 'animal-hero-${animal.id}',
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          child: AnimalPlaceholder(
            emoji: animal.emoji,
            size: 144,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            seed: animal.id.hashCode,
            animalId: animal.id,
          ),
        ),
      ),
    );
  }
}

class _InfoArea extends StatelessWidget {
  final AnimalModel animal;
  const _InfoArea({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 40,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CategoryChip(category: animal.category),
                const Spacer(),
                _HzBadge(label: animal.hzRangeLabel),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              AnimalTranslations.translateName(animal),
              style: GoogleFonts.spaceGrotesk(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              animal.scientificName,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: AppColors.textMuted,
              ),
            ),
            const Spacer(),
            _TapHint(),
          ],
        ),
      ),
    );
  }
}

class _HzBadge extends StatelessWidget {
  final String label;
  const _HzBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.accentPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.accentPrimary.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: AppColors.accentPrimary,
        ),
      ),
    );
  }
}

class _TapHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.touch_app_outlined, size: 14, color: AppColors.textMuted),
        const SizedBox(width: 4),
        Text(
          context.t.discover.tapHint,
          style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
        ),
      ],
    );
  }
}
