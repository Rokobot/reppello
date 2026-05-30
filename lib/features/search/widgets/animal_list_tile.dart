import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/animal_model.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../core/utils/animal_translations.dart';

class AnimalListTile extends StatelessWidget {
  final AnimalModel animal;

  const AnimalListTile({required this.animal, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/detail/${animal.id}'),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: Row(
          children: [
            _Avatar(emoji: animal.emoji, animalId: animal.id),
            const SizedBox(width: 16),
            Expanded(child: _Info(animal: animal)),
            const SizedBox(width: 12),
            _HzBadge(label: animal.hzRangeLabel),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String emoji;
  final String animalId;
  const _Avatar({required this.emoji, required this.animalId});

  static const Map<String, String> _images = {
    'domestic-dog': 'assets/animals/dog_image.png',
    'ant': 'assets/animals/ant_image.png',
    'common-viper': 'assets/animals/common_viper_image.png',
    'horsefly': 'assets/animals/horsefly_image.png',
    'mosquito': 'assets/animals/mosquite_image.png',
    'tick': 'assets/animals/spider_image.png',
    'wasp': 'assets/animals/wasp_image.png',
    'smooth-snake': 'assets/animals/smooth_snake_image.png',
    'wild-boar': 'assets/animals/wild_boar_image.png',
    'wolf': 'assets/animals/wolf_image.png',
    'jackal': 'assets/animals/jackal_image.png',
    'fox': 'assets/animals/fox_image.png',
    'cockroach': 'assets/animals/cockroach_image.png',
    'domestic-cat': 'assets/animals/cat_image.png',
    'bear': 'assets/animals/bear_image.png',
    'deer': 'assets/animals/deer_image.png',
    'rat': 'assets/animals/rat_image.png',
    'crow': 'assets/animals/crow_image.png',
    'grass-snake': 'assets/animals/grass_snake.png',
    'mole': 'assets/animals/mole_image.png',
  };

  @override
  Widget build(BuildContext context) {
    final imagePath = _images[animalId];
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.backgroundSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: imagePath != null
              ? Image.asset(
                  imagePath,
                  width: 52,
                  height: 52,
                  fit: BoxFit.contain,
                )
              : Text(emoji, style: const TextStyle(fontSize: 26)),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  final AnimalModel animal;
  const _Info({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AnimalTranslations.translateName(animal),
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        CategoryChip(category: animal.category),
      ],
    );
  }
}

class _HzBadge extends StatelessWidget {
  final String label;
  const _HzBadge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.accentPrimary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: GoogleFonts.spaceGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: AppColors.accentPrimary,
        ),
      ),
    );
  }
}
