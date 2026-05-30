import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/animals_data.dart';
import '../data/models/animal_model.dart';
import 'search_provider.dart';
import '../core/utils/animal_translations.dart';


final animalsProvider = Provider<List<AnimalModel>>((ref) => kAnimals);

final currentCardIndexProvider = StateProvider<int>((ref) => 0);

final filteredAnimalsProvider = Provider<List<AnimalModel>>((ref) {
  final animals = ref.watch(animalsProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();
  final category = ref.watch(selectedCategoryProvider);

  return animals.where((animal) {
    final matchesCategory =
        category == null || animal.category == category;
    final matchesQuery = query.isEmpty ||
        animal.name.toLowerCase().contains(query) ||
        AnimalTranslations.translateName(animal).toLowerCase().contains(query) ||
        animal.scientificName.toLowerCase().contains(query);
    return matchesCategory && matchesQuery;
  }).toList();
});
