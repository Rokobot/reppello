import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/animal_model.dart';
import '../../providers/audio_provider.dart';
import '../../services/ai_scan_service.dart';

enum _ScanState { idle, scanning, matched, notFound, error }

class ScanSheet extends ConsumerStatefulWidget {
  const ScanSheet({super.key});

  @override
  ConsumerState<ScanSheet> createState() => _ScanSheetState();
}

class _ScanSheetState extends ConsumerState<ScanSheet>
    with SingleTickerProviderStateMixin {
  _ScanState _state = _ScanState.idle;
  AnimalModel? _result;
  File? _imageFile;
  late final AnimationController _pulseCtrl;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final xfile = await picker.pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: 1024,
    );
    if (xfile == null || !mounted) return;

    final file = File(xfile.path);
    setState(() {
      _imageFile = file;
      _state = _ScanState.scanning;
    });

    try {
      final result = await AiScanService.identifyFromFile(file);
      if (!mounted) return;
      setState(() {
        _result = result?.animal;
        _state = result != null ? _ScanState.matched : _ScanState.notFound;
      });
    } catch (_) {
      if (mounted) setState(() => _state = _ScanState.error);
    }
  }

  void _reset() => setState(() {
        _state = _ScanState.idle;
        _result = null;
        _imageFile = null;
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        left: 20,
        right: 20,
        top: 12,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _DragHandle(),
          const SizedBox(height: 4),
          _Header(onClose: () => Navigator.of(context).pop()),
          const SizedBox(height: 20),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildBody(),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return switch (_state) {
      _ScanState.idle => _IdleOptions(onCamera: () => _pick(ImageSource.camera),
          onGallery: () => _pick(ImageSource.gallery)),
      _ScanState.scanning => _ScanningView(
          imageFile: _imageFile!, pulseCtrl: _pulseCtrl),
      _ScanState.matched => _MatchedView(
          animal: _result!,
          imageFile: _imageFile!,
          audioService: ref.read(audioServiceProvider),
          onRetry: _reset,
          onDetails: () {
            Navigator.of(context).pop();
            context.push('/detail/${_result!.id}');
          }),
      _ScanState.notFound => _NotFoundView(onRetry: _reset),
      _ScanState.error => _ErrorView(onRetry: _reset),
    };
  }
}

// ── Drag handle ───────────────────────────────────────────────────────────────

class _DragHandle extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
        child: Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.textMuted,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      );
}

// ── Header ────────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  final VoidCallback onClose;
  const _Header({required this.onClose});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '🩹  Yara Analizi',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const Spacer(),
        GestureDetector(
          onTap: onClose,
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.backgroundSurface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: const Icon(Icons.close, size: 16, color: AppColors.textMuted),
          ),
        ),
      ],
    );
  }
}

// ── Idle: pick source ─────────────────────────────────────────────────────────

class _IdleOptions extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  const _IdleOptions({required this.onCamera, required this.onGallery});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.backgroundSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.healing_outlined,
                  size: 36, color: AppColors.accentPrimary),
              const SizedBox(height: 8),
              Text(
                'Yaranın şəklini çəkin',
                style: GoogleFonts.inter(
                    fontSize: 13, color: AppColors.textSecondary),
              ),
              Text(
                'AI hansı heyvanın vurduğunu təyin edər',
                style: GoogleFonts.inter(
                    fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: _PickButton(
                icon: Icons.camera_alt_rounded,
                label: 'Kamera',
                primary: true,
                onTap: onCamera,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _PickButton(
                icon: Icons.photo_library_outlined,
                label: 'Qalereya',
                primary: false,
                onTap: onGallery,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PickButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool primary;
  final VoidCallback onTap;
  const _PickButton(
      {required this.icon,
      required this.label,
      required this.primary,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: primary
              ? AppColors.accentPrimary
              : AppColors.backgroundSurface,
          borderRadius: BorderRadius.circular(14),
          border: primary
              ? null
              : Border.all(color: AppColors.borderSubtle),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 18,
                color: primary ? Colors.white : AppColors.textSecondary),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: primary ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Scanning state ────────────────────────────────────────────────────────────

class _ScanningView extends StatelessWidget {
  final File imageFile;
  final AnimationController pulseCtrl;
  const _ScanningView({required this.imageFile, required this.pulseCtrl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(imageFile,
                  height: 180, width: double.infinity, fit: BoxFit.cover),
            ),
            Container(
              height: 180,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            AnimatedBuilder(
              animation: pulseCtrl,
              builder: (context, child) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Opacity(
                    opacity: 0.6 + 0.4 * pulseCtrl.value,
                    child: const Icon(Icons.biotech,
                        color: AppColors.accentPrimary, size: 32),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Yara analiz edilir...',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const LinearProgressIndicator(
          backgroundColor: AppColors.backgroundSurface,
          color: AppColors.accentPrimary,
          borderRadius: BorderRadius.all(Radius.circular(4)),
        ),
      ],
    );
  }
}

// ── Matched result ────────────────────────────────────────────────────────────

class _MatchedView extends StatefulWidget {
  final AnimalModel animal;
  final File imageFile;
  final dynamic audioService;
  final VoidCallback onRetry;
  final VoidCallback onDetails;

  const _MatchedView({
    required this.animal,
    required this.imageFile,
    required this.audioService,
    required this.onRetry,
    required this.onDetails,
  });

  @override
  State<_MatchedView> createState() => _MatchedViewState();
}

class _MatchedViewState extends State<_MatchedView> {
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    widget.audioService.isPlaying.addListener(_onAudioChanged);
  }

  void _onAudioChanged() {
    if (mounted) {
      setState(() {
        _isPlaying = widget.audioService.isPlaying.value &&
            widget.audioService.currentFrequency ==
                widget.animal.primaryFrequency;
      });
    }
  }

  @override
  void dispose() {
    widget.audioService.isPlaying.removeListener(_onAudioChanged);
    super.dispose();
  }

  Future<void> _toggleTone() async {
    if (_isPlaying) {
      await widget.audioService.stopTone();
    } else {
      await widget.audioService.playTone(widget.animal.primaryFrequency);
    }
  }

  @override
  Widget build(BuildContext context) {
    final animal = widget.animal;
    return Column(
      children: [
        // Matched image with overlay badge
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.file(widget.imageFile,
                  height: 160, width: double.infinity, fit: BoxFit.cover),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.accentPrimary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.white, size: 13),
                    const SizedBox(width: 4),
                    Text('Tanındı',
                        style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Animal info card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.backgroundSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Row(
            children: [
              Text(animal.emoji, style: const TextStyle(fontSize: 40)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      animal.name,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      animal.scientificName,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: AppColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      animal.hzRangeLabel,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accentPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Actions
        Row(
          children: [
            Expanded(
              child: _ActionBtn(
                label: _isPlaying ? '⏹  Dayandır' : '▶  Tonu Çal',
                primary: true,
                isStop: _isPlaying,
                onTap: _toggleTone,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _ActionBtn(
                label: 'Ətraflı',
                primary: false,
                isStop: false,
                onTap: widget.onDetails,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _RetryButton(onTap: widget.onRetry),
      ],
    );
  }
}

// ── Not found ────────────────────────────────────────────────────────────────

class _NotFoundView extends StatelessWidget {
  final VoidCallback onRetry;
  const _NotFoundView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.backgroundSurface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.search_off_rounded,
                  size: 32, color: AppColors.textMuted),
              const SizedBox(height: 8),
              Text(
                'Yara növü təyin edilmədi',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
              Text(
                'Yaranı daha yaxın, işıqlı mühitdə çəkin',
                style: GoogleFonts.inter(
                    fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _RetryButton(onTap: onRetry),
      ],
    );
  }
}

// ── Error ────────────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.danger.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
            border:
                Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wifi_off_rounded,
                  size: 28, color: AppColors.danger),
              const SizedBox(height: 8),
              Text(
                'Xəta baş verdi',
                style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.danger),
              ),
              Text(
                'İnternet bağlantınızı yoxlayın',
                style: GoogleFonts.inter(
                    fontSize: 12, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _RetryButton(onTap: onRetry),
      ],
    );
  }
}

// ── Shared action buttons ─────────────────────────────────────────────────────

class _ActionBtn extends StatelessWidget {
  final String label;
  final bool primary;
  final bool isStop;
  final VoidCallback onTap;
  const _ActionBtn({
    required this.label,
    required this.primary,
    required this.isStop,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isStop
        ? AppColors.danger
        : primary
            ? AppColors.accentPrimary
            : AppColors.backgroundSurface;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: (!primary && !isStop)
              ? Border.all(color: AppColors.borderSubtle)
              : null,
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: (primary || isStop) ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _RetryButton extends StatelessWidget {
  final VoidCallback onTap;
  const _RetryButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.refresh_rounded,
                size: 15, color: AppColors.textMuted),
            const SizedBox(width: 4),
            Text(
              'Yenidən cəhd et',
              style:
                  GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
