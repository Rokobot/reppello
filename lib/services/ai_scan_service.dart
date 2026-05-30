import 'dart:io';
import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter/foundation.dart';
import '../data/animals_data.dart';
import '../data/models/animal_model.dart';

class ScanResult {
  final AnimalModel animal;
  final List<String> medications;

  const ScanResult({required this.animal, required this.medications});
}

class AiScanService {
  static final _model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash',
  );

  /// Identifies animal from a wound photo, then fetches recommended medications.
  static Future<ScanResult?> identifyFromFile(File imageFile) async {
    final animal = await _identifyAnimal(imageFile);
    if (animal == null) return null;

    final medications = await _getMedications(animal);
    return ScanResult(animal: animal, medications: medications);
  }

  // ── Step 1: wound → animal ──────────────────────────────────────────────

  static Future<AnimalModel?> _identifyAnimal(File imageFile) async {
    final bytes = await imageFile.readAsBytes();
    final mimeType = imageFile.path.toLowerCase().endsWith('.png')
        ? 'image/png'
        : 'image/jpeg';

    final imagePart = InlineDataPart(mimeType, bytes);
    final animalNames = kAnimals.map((a) => a.name).join(', ');

    final prompt = TextPart(
      'You are a medical bite and sting identification expert.\n'
      'The image shows a bite, sting, or wound on human skin.\n'
      'Based ONLY on the wound pattern, bite marks, rash, or skin reaction visible, '
      'determine which of these animals most likely caused it:\n'
      '$animalNames\n\n'
      'Bite pattern reference:\n'
      '- Mosquito: small red bump, single puncture, round swelling\n'
      '- Tick: bull\'s-eye rash, central bite point, circular red ring\n'
      '- Wasp: red swollen raised area, single sharp sting point\n'
      '- Ant: cluster of small red dots, multiple tiny bites\n'
      '- Common Viper: two fang puncture marks ~1-2cm apart\n'
      '- Dog/Wolf/Jackal: multiple deep puncture wounds, large spacing\n'
      '- Cat: small deep narrow puncture holes\n'
      '- Rat: paired incisor marks, two parallel cuts\n'
      '- Horsefly: single large painful bleeding cut-like bite\n'
      '- Wild Boar/Bear: deep slash or gash wounds\n\n'
      'RULES:\n'
      '- Reply with ONLY the exact animal name from the list\n'
      '- No other words, punctuation, or explanation\n'
      '- If wound pattern cannot be matched, reply: none\n\n'
      'Animal that caused this wound:',
    );

    try {
      final response = await _model.generateContent([
        Content.multi([prompt, imagePart]),
      ]);

      final raw = (response.text ?? '').trim();
      debugPrint('[AiScan] Wound response: "$raw"');
      if (raw.isEmpty) return null;

      final cleaned = raw
          .split('\n')
          .first
          .replaceAll('*', '')
          .replaceAll('_', '')
          .replaceAll('"', '')
          .replaceAll("'", '')
          .trim()
          .toLowerCase();

      if (cleaned == 'none' || cleaned.isEmpty) return null;
      return _matchAnimal(cleaned);
    } catch (e) {
      debugPrint('[AiScan] Error: $e');
      return null;
    }
  }

  // ── Step 2: animal → medications ────────────────────────────────────────

  static Future<List<String>> _getMedications(AnimalModel animal) async {
    final prompt = TextPart(
      'A person was bitten or stung by a ${animal.name} (${animal.scientificName}).\n'
      'List exactly 5 over-the-counter medications or first-aid treatments that '
      'doctors commonly recommend for this type of bite or sting.\n'
      'Format: Output ONLY a plain list, one item per line.\n'
      'Include brand/generic names where helpful (e.g., "Antihistamine cream – Benadryl").\n'
      'Do NOT include prescription-only medications.\n'
      'Do NOT number the list.\n'
      'Do NOT add any explanation, headers, or extra text.',
    );

    try {
      final response =
          await _model.generateContent([Content.text(prompt.text)]);
      final text = (response.text ?? '').trim();
      debugPrint('[AiScan] Medications: $text');

      return text
          .split('\n')
          .map((l) => l.replaceAll(RegExp(r'^[-•*\d.]+\s*'), '').trim())
          .where((l) => l.isNotEmpty)
          .take(5)
          .toList();
    } catch (_) {
      return [];
    }
  }

  // ── Matching logic ───────────────────────────────────────────────────────

  static AnimalModel? _matchAnimal(String cleaned) {
    // 1. Exact
    final exact = kAnimals.where((a) => a.name.toLowerCase() == cleaned);
    if (exact.isNotEmpty) return exact.first;

    // 2. Contains
    final contains =
        kAnimals.where((a) => cleaned.contains(a.name.toLowerCase()));
    if (contains.isNotEmpty) return contains.first;

    // 3. Reversed
    final reversed =
        kAnimals.where((a) => a.name.toLowerCase().contains(cleaned));
    if (reversed.isNotEmpty) return reversed.first;

    // 4. Aliases
    const aliases = <String, String>{
      'mosquit': 'mosquito',
      'gnat': 'mosquito',
      'horse fly': 'horsefly',
      'gadfly': 'horsefly',
      'yellow jacket': 'wasp',
      'hornet': 'wasp',
      'spider': 'tick',
      'arachnid': 'tick',
      'viper': 'common-viper',
      'adder': 'common-viper',
      'snake': 'common-viper',
      'grass snake': 'grass-snake',
      'smooth snake': 'smooth-snake',
      'wild boar': 'wild-boar',
      'boar': 'wild-boar',
      'pig': 'wild-boar',
      'dog': 'domestic-dog',
      'puppy': 'domestic-dog',
      'cat': 'domestic-cat',
      'kitten': 'domestic-cat',
      'raven': 'crow',
      'rodent': 'rat',
      'mouse': 'rat',
    };
    for (final e in aliases.entries) {
      if (cleaned.contains(e.key)) {
        final m = kAnimals.where((a) => a.id == e.value);
        if (m.isNotEmpty) return m.first;
      }
    }

    // 5. Word-level
    for (final word in cleaned.split(RegExp(r'\W+'))) {
      if (word.length < 3) continue;
      for (final animal in kAnimals) {
        if (animal.name.toLowerCase().startsWith(word)) return animal;
      }
    }
    return null;
  }
}
