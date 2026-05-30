import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/audio_service.dart';

final audioServiceProvider = Provider<AudioService>((ref) {
  final service = AudioService();
  ref.onDispose(service.dispose);
  return service;
});

class FrequencyGeneratorState {
  final int frequency;
  final WaveformType waveform;

  const FrequencyGeneratorState({
    required this.frequency,
    required this.waveform,
  });

  FrequencyGeneratorState copyWith({
    int? frequency,
    WaveformType? waveform,
  }) {
    return FrequencyGeneratorState(
      frequency: frequency ?? this.frequency,
      waveform: waveform ?? this.waveform,
    );
  }
}

class FrequencyGeneratorNotifier extends StateNotifier<FrequencyGeneratorState> {
  FrequencyGeneratorNotifier()
      : super(const FrequencyGeneratorState(
          frequency: 15000,
          waveform: WaveformType.sine,
        ));

  void setFrequency(int hz) {
    state = state.copyWith(frequency: hz);
  }

  void setWaveform(WaveformType type) {
    state = state.copyWith(waveform: type);
  }
}

final frequencyGeneratorProvider =
    StateNotifierProvider<FrequencyGeneratorNotifier, FrequencyGeneratorState>((ref) {
  return FrequencyGeneratorNotifier();
});
