import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/enums.dart';
import '../../../i18n/strings.g.dart';

class FilterChipsRow extends StatelessWidget {
  final AnimalCategory? selected;
  final ValueChanged<AnimalCategory?> onSelected;

  const FilterChipsRow({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  static const _categories = [
    null,
    AnimalCategory.insect,
    AnimalCategory.reptile,
    AnimalCategory.mammal,
    AnimalCategory.canine,
    AnimalCategory.feline,
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _categories.length,
        separatorBuilder: (context, i) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = selected == category;
          final tr = context.t;
          final label = switch (category) {
            null => tr.search.filterAll,
            AnimalCategory.insect => tr.search.filterInsects,
            AnimalCategory.reptile => tr.search.filterReptiles,
            AnimalCategory.mammal => tr.search.filterMammals,
            AnimalCategory.canine => tr.search.filterCanines,
            AnimalCategory.feline => tr.search.filterFelines,
          };
          return _FilterChip(
            label: label,
            isSelected: isSelected,
            onTap: () => onSelected(category),
          );
        },
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.accentPrimary.withValues(alpha: 0.15)
              : AppColors.backgroundSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.accentPrimary.withValues(alpha: 0.4)
                : AppColors.borderSubtle,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? AppColors.accentPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
