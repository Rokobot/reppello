import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/hz_formatter.dart';
import '../../../i18n/strings.g.dart';
import '../../../services/audio_service.dart';
import 'waveform_painter.dart';

class PlayHzButton extends StatefulWidget {
  final AudioService audioService;
  final int frequencyHz;
  final WaveformType waveType;

  const PlayHzButton({
    required this.audioService,
    required this.frequencyHz,
    this.waveType = WaveformType.sine,
    super.key,
  });

  @override
  State<PlayHzButton> createState() => _PlayHzButtonState();
}

class _PlayHzButtonState extends State<PlayHzButton> {
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    widget.audioService.isPlaying.addListener(_onPlayStateChanged);
    _onPlayStateChanged();
  }

  void _onPlayStateChanged() {
    if (mounted) {
      setState(() {
        _isPlaying = widget.audioService.isPlaying.value &&
            widget.audioService.currentFrequency == widget.frequencyHz &&
            widget.audioService.currentWaveformType == widget.waveType;
      });
    }
  }

  @override
  void didUpdateWidget(PlayHzButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.frequencyHz != widget.frequencyHz ||
        oldWidget.waveType != widget.waveType ||
        oldWidget.audioService != widget.audioService) {
      oldWidget.audioService.isPlaying.removeListener(_onPlayStateChanged);
      widget.audioService.isPlaying.addListener(_onPlayStateChanged);
      _onPlayStateChanged();
    }
  }

  @override
  void dispose() {
    widget.audioService.isPlaying.removeListener(_onPlayStateChanged);
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_isPlaying) {
      await widget.audioService.stopTone();
    } else {
      await widget.audioService.playTone(widget.frequencyHz, waveType: widget.waveType);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_isPlaying) ...[
          AnimatedWaveform(isPlaying: _isPlaying, waveType: widget.waveType),
          const SizedBox(height: 12),
        ],
        _Button(
          isPlaying: _isPlaying,
          frequencyHz: widget.frequencyHz,
          onTap: _toggle,
        ),
      ],
    );
  }
}

class _Button extends StatelessWidget {
  final bool isPlaying;
  final int frequencyHz;
  final VoidCallback onTap;

  const _Button({
    required this.isPlaying,
    required this.frequencyHz,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor:
              isPlaying ? AppColors.danger : AppColors.accentPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: Icon(
          isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
          size: 24,
        ),
        label: Text(
          isPlaying
              ? context.t.detail.stopTone
              : '${context.t.detail.playTone} · ${HzFormatter.format(frequencyHz)}',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
