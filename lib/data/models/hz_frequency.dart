class HzFrequency {
  final String label;
  final int minHz;
  final int maxHz;
  final double effectLevel;

  const HzFrequency({
    required this.label,
    required this.minHz,
    required this.maxHz,
    required this.effectLevel,
  });

  int get midHz => (minHz + maxHz) ~/ 2;
}
