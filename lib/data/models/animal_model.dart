import 'enums.dart';
import 'habitat_zone.dart';
import 'hz_frequency.dart';

class AnimalModel {
  final String id;
  final String name;
  final String scientificName;
  final AnimalCategory category;
  final String description;
  final DangerLevel dangerLevel;
  final List<HzFrequency> frequencies;
  final List<int> activeMonths;
  final String emoji;
  final String funFact;
  final List<HabitatZone> habitatZones;
  final List<String> countryFlags;

  /// Ordered list of countries where this animal is most prevalent.
  /// Each entry: {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.9}
  final List<Map<String, dynamic>> topCountries;

  /// Risk level per demographic group: 'children', 'elderly', 'adults', 'outdoors'
  /// Value: 0.0 – 1.0
  final Map<String, double> riskByGroup;

  const AnimalModel({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.category,
    required this.description,
    required this.dangerLevel,
    required this.frequencies,
    required this.activeMonths,
    required this.emoji,
    this.funFact = '',
    this.habitatZones = const [],
    this.countryFlags = const [],
    this.topCountries = const [],
    this.riskByGroup = const {},
  });

  int get primaryFrequency =>
      frequencies.isNotEmpty ? frequencies.first.midHz : 1000;

  String get hzRangeLabel {
    if (frequencies.isEmpty) return '';
    final first = frequencies.first;
    final minK = first.minHz >= 1000 ? '${first.minHz ~/ 1000}k' : '${first.minHz}';
    final maxK = first.maxHz >= 1000 ? '${first.maxHz ~/ 1000}k' : '${first.maxHz}';
    return '$minK–${maxK}Hz';
  }

  List<String> get continents {
    final Set<String> result = {};
    for (final country in topCountries) {
      final flag = country['flag'] as String? ?? '';
      final name = country['name'] as String? ?? '';

      if (flag == '🌍') {
        result.addAll(['Europe', 'Africa']);
      } else if (flag == '🌎') {
        result.add('Americas');
      } else if (flag == '🌏') {
        result.addAll(['Asia', 'Australia']);
      } else {
        final lowerName = name.toLowerCase();
        if (lowerName.contains('brazil') || lowerName.contains('mexico') || lowerName.contains('colombia') || lowerName.contains('argentina') || lowerName.contains('chile') || lowerName.contains('peru') || lowerName.contains('venezuela') || lowerName.contains('ecuador') || lowerName.contains('bolivia') || lowerName.contains('paraguay') || lowerName.contains('uruguay')) {
          result.add('South America');
        } else if (lowerName.contains('usa') || lowerName.contains('canada') || lowerName.contains('united states') || lowerName.contains('greenland')) {
          result.add('North America');
        } else if (lowerName.contains('russia') || lowerName.contains('china') || lowerName.contains('india') || lowerName.contains('bangladesh') || lowerName.contains('japan') || lowerName.contains('indonesia') || lowerName.contains('pakistan') || lowerName.contains('vietnam') || lowerName.contains('thailand') || lowerName.contains('azerbaijan') || lowerName.contains('turkey') || lowerName.contains('iran') || lowerName.contains('nepal') || lowerName.contains('saudi arabia') || lowerName.contains('philippines') || lowerName.contains('korea') || lowerName.contains('malaysia') || lowerName.contains('mongolia') || lowerName.contains('kazakhstan') || lowerName.contains('uzbekistan') || lowerName.contains('kyrgyzstan') || lowerName.contains('tajikistan') || lowerName.contains('turkmenistan') || lowerName.contains('georgia') || lowerName.contains('armenia')) {
          result.add('Asia');
          if (lowerName.contains('russia') || lowerName.contains('azerbaijan') || lowerName.contains('turkey')) {
            result.add('Europe');
          }
        } else if (lowerName.contains('germany') || lowerName.contains('uk') || lowerName.contains('spain') || lowerName.contains('sweden') || lowerName.contains('france') || lowerName.contains('italy') || lowerName.contains('austria') || lowerName.contains('poland') || lowerName.contains('ukraine') || lowerName.contains('greece') || lowerName.contains('finland') || lowerName.contains('norway') || lowerName.contains('netherlands') || lowerName.contains('belgium') || lowerName.contains('switzerland') || lowerName.contains('portugal') || lowerName.contains('ireland') || lowerName.contains('denmark')) {
          result.add('Europe');
        } else if (lowerName.contains('nigeria') || lowerName.contains('south africa') || lowerName.contains('kenya') || lowerName.contains('egypt') || lowerName.contains('ethiopia') || lowerName.contains('congo') || lowerName.contains('tanzania') || lowerName.contains('morocco') || lowerName.contains('algeria') || lowerName.contains('uganda') || lowerName.contains('ghana') || lowerName.contains('angola') || lowerName.contains('mozambique') || lowerName.contains('madagascar') || lowerName.contains('zimbabwe') || lowerName.contains('sudan')) {
          result.add('Africa');
        } else if (lowerName.contains('australia') || lowerName.contains('new zealand') || lowerName.contains('fiji') || lowerName.contains('papua') || lowerName.contains('tasmania')) {
          result.add('Australia');
        }
      }
    }
    
    if (result.isEmpty) {
      for (final flag in countryFlags) {
        if (flag == '🌍') {
          result.addAll(['Europe', 'Africa']);
        } else if (flag == '🌎') {
          result.add('Americas');
        } else if (flag == '🌏') {
          result.addAll(['Asia', 'Australia']);
        } else if (flag == '🇪🇺') {
          result.add('Europe');
        } else if (flag == '🇺🇸' || flag == '🇨🇦') {
          result.add('North America');
        } else if (flag == '🇦🇺') {
          result.add('Australia');
        } else if (flag == '🇧🇷') {
          result.add('South America');
        } else if (flag == '🇳🇬' || flag == '🇿🇦') {
          result.add('Africa');
        } else if (flag == '🇮🇳' || flag == '🇨🇳' || flag == '🇯🇵') {
          result.add('Asia');
        }
      }
    }

    if (result.isEmpty) {
      result.add('Eurasia');
    }
    
    return result.toList();
  }
}
