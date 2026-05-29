enum AnimalCategory {
  insect,
  reptile,
  mammal,
  canine,
  feline;

  String get displayName {
    return switch (this) {
      AnimalCategory.insect => 'Insect',
      AnimalCategory.reptile => 'Reptile',
      AnimalCategory.mammal => 'Mammal',
      AnimalCategory.canine => 'Canine',
      AnimalCategory.feline => 'Feline',
    };
  }
}

enum DangerLevel {
  low,
  medium,
  high;

  String get displayName {
    return switch (this) {
      DangerLevel.low => 'Low',
      DangerLevel.medium => 'Medium',
      DangerLevel.high => 'High',
    };
  }
}
