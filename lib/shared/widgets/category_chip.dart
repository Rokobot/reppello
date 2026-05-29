import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/enums.dart';
import '../../i18n/strings.g.dart';

class CategoryChip extends StatelessWidget {
  final AnimalCategory category;

  const CategoryChip({required this.category, super.key});

  Color get _color => switch (category) {
        AnimalCategory.insect => const Color(0xFFD29922),
        AnimalCategory.reptile => const Color(0xFF3FB950),
        AnimalCategory.mammal => AppColors.accentSecondary,
        AnimalCategory.canine => const Color(0xFFBC8CFF),
        AnimalCategory.feline => const Color(0xFFFF7B72),
      };

  IconData get _icon => switch (category) {
        AnimalCategory.insect => Icons.bug_report_outlined,
        AnimalCategory.reptile => Icons.waves_outlined,
        AnimalCategory.mammal => Icons.pets_outlined,
        AnimalCategory.canine => Icons.pets,
        AnimalCategory.feline => Icons.pets,
      };

  @override
  Widget build(BuildContext context) {
    final t = context.t.categories;
    final label = switch (category) {
      AnimalCategory.insect => t.insect,
      AnimalCategory.reptile => t.reptile,
      AnimalCategory.mammal => t.mammal,
      AnimalCategory.canine => t.canine,
      AnimalCategory.feline => t.feline,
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
