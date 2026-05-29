abstract final class HzFormatter {
  static String format(int hz) {
    if (hz >= 1000) {
      final kHz = hz / 1000;
      return kHz % 1 == 0 ? '${kHz.toInt()} kHz' : '${kHz.toStringAsFixed(1)} kHz';
    }
    return '$hz Hz';
  }

  static String formatRange(int minHz, int maxHz) {
    return '${format(minHz)} – ${format(maxHz)}';
  }
}
