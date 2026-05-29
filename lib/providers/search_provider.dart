import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/enums.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final selectedCategoryProvider = StateProvider<AnimalCategory?>((ref) => null);
