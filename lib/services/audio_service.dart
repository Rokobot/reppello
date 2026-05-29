import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

class AudioService {
  final AudioPlayer _player = AudioPlayer();
  final ValueNotifier<bool> isPlaying = ValueNotifier(false);
  int? currentFrequency;

  Future<void> playTone(int frequencyHz) async {
    await stopTone();
    currentFrequency = frequencyHz;
    final bytes = _generateSineWaveWav(frequencyHz);
    await _player.setReleaseMode(ReleaseMode.loop);
    await _player.play(BytesSource(bytes));
    isPlaying.value = true;
  }

  Future<void> stopTone() async {
    await _player.stop();
    isPlaying.value = false;
    currentFrequency = null;
  }

  void dispose() {
    _player.dispose();
    isPlaying.dispose();
  }

  // Generates a seamlessly-looping WAV buffer containing exactly N complete
  // cycles of a sine wave, where N = freq / gcd(sampleRate, freq).
  Uint8List _generateSineWaveWav(int frequencyHz) {
    const int sampleRate = 44100;
    const int bitsPerSample = 16;
    const int channels = 1;
    const double amplitude = 0.5;

    final int g = _gcd(sampleRate, frequencyHz);
    final int numCycles = frequencyHz ~/ g;
    final int numSamples = numCycles * sampleRate ~/ frequencyHz;

    final int dataSize = numSamples * 2;
    final ByteData wav = ByteData(44 + dataSize);

    // RIFF header
    _writeAscii(wav, 0, 'RIFF');
    wav.setUint32(4, 36 + dataSize, Endian.little);
    _writeAscii(wav, 8, 'WAVE');

    // fmt chunk
    _writeAscii(wav, 12, 'fmt ');
    wav.setUint32(16, 16, Endian.little);
    wav.setUint16(20, 1, Endian.little); // PCM
    wav.setUint16(22, channels, Endian.little);
    wav.setUint32(24, sampleRate, Endian.little);
    wav.setUint32(28, sampleRate * channels * bitsPerSample ~/ 8, Endian.little);
    wav.setUint16(32, channels * bitsPerSample ~/ 8, Endian.little);
    wav.setUint16(34, bitsPerSample, Endian.little);

    // data chunk
    _writeAscii(wav, 36, 'data');
    wav.setUint32(40, dataSize, Endian.little);

    final double twoPiF = 2 * pi * frequencyHz;
    for (int i = 0; i < numSamples; i++) {
      final double t = i / sampleRate;
      final double sample = amplitude * sin(twoPiF * t);
      final int value = (sample * 32767).round().clamp(-32768, 32767);
      wav.setInt16(44 + i * 2, value, Endian.little);
    }

    return wav.buffer.asUint8List();
  }

  int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

  void _writeAscii(ByteData data, int offset, String s) {
    for (int i = 0; i < s.length; i++) {
      data.setUint8(offset + i, s.codeUnitAt(i));
    }
  }
}
