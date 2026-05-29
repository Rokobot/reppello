import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../i18n/strings.g.dart';
import '../../providers/animals_provider.dart';
import '../../providers/search_provider.dart';
import 'widgets/animal_list_tile.dart';
import 'widgets/filter_chips_row.dart';
import 'widgets/search_bar_widget.dart';

class SearchScreen extends ConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filtered = ref.watch(filteredAnimalsProvider);
    final query = ref.watch(searchQueryProvider);
    final category = ref.watch(selectedCategoryProvider);
    final tr = context.t;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _SearchHeader(
              title: tr.nav.search,
              query: query,
              placeholder: tr.search.placeholder,
              onQueryChanged: (v) =>
                  ref.read(searchQueryProvider.notifier).state = v,
            ),
            const SizedBox(height: 12),
            FilterChipsRow(
              selected: category,
              onSelected: (c) =>
                  ref.read(selectedCategoryProvider.notifier).state = c,
            ),
            const SizedBox(height: 8),
            _ResultsCount(count: filtered.length),
            Expanded(
              child: filtered.isEmpty
                  ? _EmptyState(message: tr.search.noResults)
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) =>
                          AnimalListTile(animal: filtered[index]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchHeader extends StatelessWidget {
  final String title;
  final String query;
  final String placeholder;
  final ValueChanged<String> onQueryChanged;

  const _SearchHeader({
    required this.title,
    required this.query,
    required this.placeholder,
    required this.onQueryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SearchBarWidget(
            initialValue: query,
            placeholder: placeholder,
            onChanged: onQueryChanged,
          ),
        ],
      ),
    );
  }
}

class _ResultsCount extends StatelessWidget {
  final int count;
  const _ResultsCount({required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Text(
        '$count ${count == 1 ? 'result' : 'results'}',
        style: GoogleFonts.inter(fontSize: 12, color: AppColors.textMuted),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 36,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try a different search or filter',
            style: GoogleFonts.inter(fontSize: 14, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
