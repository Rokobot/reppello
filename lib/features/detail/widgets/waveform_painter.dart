import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../services/audio_service.dart';

class AnimatedWaveform extends StatefulWidget {
  final bool isPlaying;
  final WaveformType waveType;

  const AnimatedWaveform({
    required this.isPlaying,
    this.waveType = WaveformType.sine,
    super.key,
  });

  @override
  State<AnimatedWaveform> createState() => _AnimatedWaveformState();
}

class _AnimatedWaveformState extends State<AnimatedWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.isPlaying) _controller.repeat();
  }

  @override
  void didUpdateWidget(AnimatedWaveform oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isPlaying) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => CustomPaint(
          painter: _WaveformPainter(
            phase: _controller.value * 2 * pi,
            color: AppColors.accentPrimary,
            waveType: widget.waveType,
          ),
          size: const Size(double.infinity, 40),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final double phase;
  final Color color;
  final WaveformType waveType;

  const _WaveformPainter({
    required this.phase,
    required this.color,
    required this.waveType,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    const steps = 120;

    for (int i = 0; i <= steps; i++) {
      final x = size.width * i / steps;
      final envelope = sin(pi * i / steps);
      
      final double angle = (i / steps * 3 * 2 * pi) + phase;
      double waveVal;

      switch (waveType) {
        case WaveformType.sine:
          waveVal = sin(angle);
          break;
        case WaveformType.square:
          waveVal = sin(angle) >= 0 ? 0.75 : -0.75;
          break;
        case WaveformType.triangle:
          final double periodProgress = (angle / (2 * pi)) % 1.0;
          if (periodProgress < 0.25) {
            waveVal = periodProgress * 4.0;
          } else if (periodProgress < 0.75) {
            waveVal = 2.0 - (periodProgress * 4.0);
          } else {
            waveVal = (periodProgress * 4.0) - 4.0;
          }
          break;
        case WaveformType.sawtooth:
          final double periodProgress = (angle / (2 * pi)) % 1.0;
          waveVal = 2.0 * periodProgress - 1.0;
          break;
      }

      final y = size.height / 2 - envelope * (size.height * 0.38) * waveVal;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_WaveformPainter old) =>
      old.phase != phase || old.color != color || old.waveType != waveType;
}
