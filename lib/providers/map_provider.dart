import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/enums.dart';

final selectedMapAnimalIdProvider = StateProvider<String?>((ref) => null);

final mapCategoryFilterProvider = StateProvider<AnimalCategory?>((ref) => null);

final mapSearchQueryProvider = StateProvider<String>((ref) => '');
