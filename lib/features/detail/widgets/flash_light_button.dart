import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:torch_light/torch_light.dart';
import '../../../core/theme/app_colors.dart';
import '../../../i18n/strings.g.dart';

/// Heyvana xas fənər titrəmə patternləri (millisaniyə intervalları).
/// Hər cüt: [aç, qapat] — ardıcıl titrəmə.
const Map<String, List<int>> _flashPatterns = {
  // Böcəklər — sürətli, xaotik
  'mosquito':    [60, 40, 60, 40, 60, 200, 60, 40, 60, 40],
  'horsefly':    [80, 50, 80, 50, 150, 80, 50, 80, 50],
  'wasp':        [40, 30, 40, 30, 40, 30, 250, 40, 30, 40],
  'spider':      [100, 60, 100, 60, 100, 300, 100, 60],
  'ant':         [50, 50, 50, 50, 200, 50, 50, 50],
  'cockroach':   [30, 30, 30, 30, 30, 300, 30, 30, 30],
  // İlanlar — yavaş, aritmik
  'common-viper':  [300, 150, 300, 150, 600, 300, 150],
  'grass-snake':   [250, 200, 400, 200, 250],
  'smooth-snake':  [200, 200, 200, 500, 200, 200],
  // İtlər / meşə heyvanları — orta sürət
  'domestic-dog':  [120, 80, 120, 80, 400, 120, 80],
  'wolf':          [200, 100, 200, 100, 200, 500, 200],
  'jackal':        [150, 80, 150, 300, 150, 80, 150],
  'fox':           [100, 70, 100, 70, 300, 100, 70],
  // Pişik
  'domestic-cat':  [80, 60, 80, 60, 350, 80, 60, 80],
  // Meşə
  'wild-boar':     [250, 100, 100, 100, 250, 500, 250],
  'bear':          [400, 200, 400, 200, 800, 400, 200],
  'deer':          [150, 150, 400, 150, 150],
  'rat':           [50, 40, 50, 40, 50, 250, 50, 40],
  'crow':          [60, 60, 180, 60, 60, 300, 60, 60],
  'mole':          [120, 100, 350, 120, 100],
};

List<int> _patternFor(String animalId) =>
    _flashPatterns[animalId] ?? [150, 100, 150, 100, 150, 300];

class FlashLightButton extends StatefulWidget {
  final String animalId;

  const FlashLightButton({required this.animalId, super.key});

  @override
  State<FlashLightButton> createState() => _FlashLightButtonState();
}

class _FlashLightButtonState extends State<FlashLightButton>
    with SingleTickerProviderStateMixin {
  bool _isFlashing = false;
  bool _torchAvailable = false;
  Timer? _timer;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
    _checkTorch();
  }

  Future<void> _checkTorch() async {
    try {
      final available = await TorchLight.isTorchAvailable();
      if (mounted) setState(() => _torchAvailable = available);
    } catch (_) {}
  }

  Future<void> _toggle() async {
    if (!_torchAvailable) {
      _showUnavailable();
      return;
    }
    if (_isFlashing) {
      _stopFlash();
    } else {
      _startFlash();
    }
  }

  void _startFlash() {
    setState(() => _isFlashing = true);
    _runPattern();
  }

  void _runPattern() {
    if (!_isFlashing || !mounted) return;
    final pattern = _patternFor(widget.animalId);
    int index = 0;

    void next() {
      if (!_isFlashing || !mounted) {
        TorchLight.disableTorch();
        return;
      }
      final isOn = index % 2 == 0;
      final ms = pattern[index % pattern.length];

      if (isOn) {
        TorchLight.enableTorch();
      } else {
        TorchLight.disableTorch();
      }
      index++;

      _timer = Timer(Duration(milliseconds: ms), next);
    }

    next();
  }

  void _stopFlash() {
    _timer?.cancel();
    _timer = null;
    setState(() => _isFlashing = false);
    TorchLight.disableTorch();
  }

  void _showUnavailable() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.t.detail.flashUnavailable,
          style: GoogleFonts.inter(color: AppColors.textPrimary),
        ),
        backgroundColor: AppColors.backgroundCard,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  @override
  void dispose() {
    _stopFlash();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return ScaleTransition(
      scale: _isFlashing ? _pulse : const AlwaysStoppedAnimation(1.0),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: FilledButton.icon(
          onPressed: _toggle,
          style: FilledButton.styleFrom(
            backgroundColor: _isFlashing
                ? const Color(0xFFFFBB00)
                : AppColors.backgroundCard,
            foregroundColor: _isFlashing
                ? AppColors.backgroundPrimary
                : AppColors.textPrimary,
            side: _isFlashing
                ? null
                : const BorderSide(color: AppColors.borderSubtle),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: Icon(
            _isFlashing
                ? Icons.flashlight_off_rounded
                : Icons.flashlight_on_rounded,
            size: 22,
          ),
          label: Text(
            _isFlashing
                ? tr.detail.flashStop
                : tr.detail.flashDistract,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
