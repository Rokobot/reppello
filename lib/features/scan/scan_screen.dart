import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/audio_provider.dart';
import '../../services/ai_scan_service.dart';
import '../../services/audio_service.dart';
import '../../shared/widgets/animal_placeholder.dart';

enum _ScanState { idle, scanning, matched, notFound, error }

class ScanScreen extends ConsumerStatefulWidget {
  const ScanScreen({super.key});

  @override
  ConsumerState<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends ConsumerState<ScanScreen>
    with SingleTickerProviderStateMixin {
  _ScanState _state = _ScanState.idle;
  ScanResult? _result;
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
    final xfile = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1080,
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
        _result = result;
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
    final audioService = ref.read(audioServiceProvider);
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                child: _buildBody(audioService),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(AudioService audioService) {
    return switch (_state) {
      _ScanState.idle => _IdleView(
          key: const ValueKey('idle'),
          onCamera: () => _pick(ImageSource.camera),
          onGallery: () => _pick(ImageSource.gallery),
        ),
      _ScanState.scanning => _ScanningView(
          key: const ValueKey('scanning'),
          imageFile: _imageFile!,
          pulseCtrl: _pulseCtrl,
        ),
      _ScanState.matched => _MatchedView(
          key: ValueKey(_result!.animal.id),
          result: _result!,
          audioService: audioService,
          onRetry: _reset,
          onDetails: () => context.push('/detail/${_result!.animal.id}'),
        ),
      _ScanState.notFound => _NotFoundView(
          key: const ValueKey('notFound'),
          onRetry: _reset,
        ),
      _ScanState.error => _ErrorView(
          key: const ValueKey('error'),
          onRetry: _reset,
        ),
    };
  }
}

// ── Header ────────────────────────────────────────────────────────────────────

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Yara Analizi',
            style: GoogleFonts.spaceGrotesk(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          Text(
            'AI ilə hansı heyvanın vurduğunu öyrən',
            style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

// ── Idle view ─────────────────────────────────────────────────────────────────

class _IdleView extends StatelessWidget {
  final VoidCallback onCamera;
  final VoidCallback onGallery;
  const _IdleView(
      {required this.onCamera, required this.onGallery, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Spacer(),
          // Illustration
          Container(
            width: double.infinity,
            height: 220,
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.accentPrimary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.healing_outlined,
                      size: 36, color: AppColors.accentPrimary),
                ),
                const SizedBox(height: 16),
                Text(
                  'Yaranın şəklini çəkin',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Isırma, sancma və ya cızıq izini kameraya tutun.\nAI hansı heyvanın vurduğunu müəyyən edər.',
                  style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.textMuted, height: 1.5),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Buttons
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton.icon(
              onPressed: onCamera,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.accentPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.camera_alt_rounded, size: 22),
              label: Text('Kamera ilə çək',
                  style: GoogleFonts.inter(
                      fontSize: 16, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: OutlinedButton.icon(
              onPressed: onGallery,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderSubtle),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.photo_library_outlined,
                  size: 20, color: AppColors.textSecondary),
              label: Text('Qalereyadan seç',
                  style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary)),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

// ── Scanning view ─────────────────────────────────────────────────────────────

class _ScanningView extends StatelessWidget {
  final File imageFile;
  final AnimationController pulseCtrl;
  const _ScanningView(
      {required this.imageFile, required this.pulseCtrl, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 16),
          Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.file(imageFile,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover),
              ),
              Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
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
                          color: AppColors.accentPrimary, size: 40),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Yara analiz edilir...',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Repello AI işləyir',
                      style: GoogleFonts.inter(
                          fontSize: 13, color: Colors.white60),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const LinearProgressIndicator(
            backgroundColor: AppColors.backgroundCard,
            color: AppColors.accentPrimary,
            borderRadius: BorderRadius.all(Radius.circular(4)),
            minHeight: 4,
          ),
        ],
      ),
    );
  }
}

// ── Matched view ──────────────────────────────────────────────────────────────

class _MatchedView extends StatefulWidget {
  final ScanResult result;
  final AudioService audioService;
  final VoidCallback onRetry;
  final VoidCallback onDetails;

  const _MatchedView({
    required this.result,
    required this.audioService,
    required this.onRetry,
    required this.onDetails,
    super.key,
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
                widget.result.animal.primaryFrequency;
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
      await widget.audioService
          .playTone(widget.result.animal.primaryFrequency);
    }
  }

  @override
  Widget build(BuildContext context) {
    final animal = widget.result.animal;
    final meds = widget.result.medications;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Animal card ────────────────────────────────────────────────
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              children: [
                // Image
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(20)),
                  child: SizedBox(
                    height: 180,
                    width: double.infinity,
                    child: AnimalPlaceholder(
                      emoji: animal.emoji,
                      animalId: animal.id,
                      size: 72,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              animal.name,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              animal.scientificName,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                fontStyle: FontStyle.italic,
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              animal.hzRangeLabel,
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppColors.accentPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Recognised badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.accentPrimary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: AppColors.accentPrimary
                                  .withValues(alpha: 0.3)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check_circle,
                                color: AppColors.accentPrimary, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'Tanındı',
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.accentPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // ── Play tone toggle ───────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: _toggleTone,
              style: FilledButton.styleFrom(
                backgroundColor:
                    _isPlaying ? AppColors.danger : AppColors.accentPrimary,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              icon: Icon(
                _isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded,
                size: 22,
              ),
              label: Text(
                _isPlaying
                    ? 'Dayandır'
                    : '▶  ${animal.hzRangeLabel} Tonu Çal',
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ── Medications ────────────────────────────────────────────────
          if (meds.isNotEmpty) ...[
            Text(
              '💊  Tövsiyə olunan dərmanlar',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            ...meds.map((med) => _MedTile(med: med)),
            const SizedBox(height: 12),
            // Disclaimer
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: AppColors.danger.withValues(alpha: 0.25)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: AppColors.danger, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Mütləq şəkildə əczanədə dəqiqləşdirin!\n'
                      'Bu məlumat yalnız ilkin istiqamət üçündür. '
                      'Həkimə müraciət etmək tövsiyə olunur.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        height: 1.5,
                        color: AppColors.danger,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 16),

          // ── Actions ────────────────────────────────────────────────────
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: widget.onDetails,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.borderSubtle),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.info_outline,
                      size: 18, color: AppColors.textSecondary),
                  label: Text('Ətraflı',
                      style: GoogleFonts.inter(
                          fontSize: 14, color: AppColors.textSecondary)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: widget.onRetry,
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.borderSubtle),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: const Icon(Icons.refresh_rounded,
                      size: 18, color: AppColors.textSecondary),
                  label: Text('Yenidən',
                      style: GoogleFonts.inter(
                          fontSize: 14, color: AppColors.textSecondary)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _MedTile extends StatelessWidget {
  final String med;
  const _MedTile({required this.med});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.accentPrimary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              med,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Not found ─────────────────────────────────────────────────────────────────

class _NotFoundView extends StatelessWidget {
  final VoidCallback onRetry;
  const _NotFoundView({required this.onRetry, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            height: 160,
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.search_off_rounded,
                    size: 40, color: AppColors.textMuted),
                const SizedBox(height: 12),
                Text(
                  'Yara növü təyin edilmədi',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Yaranı daha yaxın, işıqlı mühitdə çəkin',
                  style: GoogleFonts.inter(
                      fontSize: 13, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _RetryBtn(onTap: onRetry),
        ],
      ),
    );
  }
}

// ── Error ─────────────────────────────────────────────────────────────────────

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const _ErrorView({required this.onRetry, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            height: 140,
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
              border:
                  Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off_rounded,
                    size: 36, color: AppColors.danger),
                const SizedBox(height: 10),
                Text('Xəta baş verdi',
                    style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.danger)),
                Text('İnternet bağlantınızı yoxlayın',
                    style: GoogleFonts.inter(
                        fontSize: 13, color: AppColors.textMuted)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _RetryBtn(onTap: onRetry),
        ],
      ),
    );
  }
}

class _RetryBtn extends StatelessWidget {
  final VoidCallback onTap;
  const _RetryBtn({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.borderSubtle),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        icon: const Icon(Icons.refresh_rounded,
            size: 20, color: AppColors.textSecondary),
        label: Text('Yenidən cəhd et',
            style: GoogleFonts.inter(
                fontSize: 15, color: AppColors.textSecondary)),
      ),
    );
  }
}
