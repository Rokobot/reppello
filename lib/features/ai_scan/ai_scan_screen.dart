import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../i18n/strings.g.dart';
import '../../providers/ad_provider.dart';
import '../../providers/audio_provider.dart';
import '../../services/ai_scan_service.dart';
import '../../services/audio_service.dart';
import '../../shared/widgets/animal_placeholder.dart';

enum _ScanState { idle, scanning, matched, notFound, error }

class AiScanScreen extends ConsumerStatefulWidget {
  const AiScanScreen({super.key});

  @override
  ConsumerState<AiScanScreen> createState() => _AiScanScreenState();
}

class _AiScanScreenState extends ConsumerState<AiScanScreen>
    with SingleTickerProviderStateMixin {
  _ScanState _state = _ScanState.idle;
  ScanResult? _result;
  File? _imageFile;
  late final AnimationController _pulseCtrl;
  InterstitialAd? _interstitialAd;
  int? _lastIndex;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    
    // 2. Load the normal interstitial ad (for scan result exit)
    _loadInterstitialAd();
  }

  void _showTabOpenAd() {
    ref.read(adServiceProvider).loadInterstitialAd(
      onAdLoaded: (ad) {
        ad.fullScreenContentCallback = FullScreenContentCallback(
          onAdDismissedFullScreenContent: (ad) {
            ad.dispose();
          },
          onAdFailedToShowFullScreenContent: (ad, error) {
            ad.dispose();
          },
        );
        ad.show();
      },
      onAdFailedToLoad: (error) {
        debugPrint('Tab open interstitial ad failed to load: $error');
      },
    );
  }

  void _loadInterstitialAd() {
    ref.read(adServiceProvider).loadInterstitialAd(
      onAdLoaded: (ad) {
        _interstitialAd = ad;
        _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
          onAdDismissedFullScreenContent: (ad) {
            ad.dispose();
            _loadInterstitialAd();
          },
          onAdFailedToShowFullScreenContent: (ad, error) {
            ad.dispose();
            _loadInterstitialAd();
          },
        );
      },
      onAdFailedToLoad: (err) {
        debugPrint('Interstitial ad failed to load: $err');
      },
    );
  }

  void _showInterstitialAd() {
    if (_interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null;
    }
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    _interstitialAd?.dispose();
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

  void _reset() {
    if (_result != null) {
      _showInterstitialAd();
    }
    setState(() {
      _state = _ScanState.idle;
      _result = null;
      _imageFile = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    try {
      final shell = StatefulNavigationShell.of(context);
      final currentIndex = shell.currentIndex;
      if (currentIndex == 2 && _lastIndex != 2) {
        _lastIndex = 2;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _showTabOpenAd();
        });
      } else {
        _lastIndex = currentIndex;
      }
    } catch (e) {
      debugPrint('StatefulNavigationShell not found: $e');
    }

    final audioService = ref.read(audioServiceProvider);
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _AiScanHeader(),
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
          onDetails: () {
            _showInterstitialAd();
            context.push('/detail/${_result!.animal.id}');
          },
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

class _AiScanHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.accentPrimary, Color(0xFF1A7A30)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.biotech, size: 20, color: Colors.white),
              ),
              const SizedBox(width: 12),
              Text(
                context.t.aiScan.title,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            context.t.aiScan.subtitle,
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
  const _IdleView({required this.onCamera, required this.onGallery, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Spacer(),
          // Illustration card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      colors: [
                        AppColors.accentPrimary.withValues(alpha: 0.25),
                        AppColors.accentPrimary.withValues(alpha: 0.05),
                      ],
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.healing_outlined,
                      size: 40, color: AppColors.accentPrimary),
                ),
                const SizedBox(height: 20),
                Text(
                  context.t.aiScan.idleTitle,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.t.aiScan.idleDesc,
                  style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textMuted,
                      height: 1.6),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                // Feature chips
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    const _FeatureChip(icon: Icons.psychology_outlined, label: 'Repello AI'),
                    _FeatureChip(icon: Icons.medication_outlined, label: context.t.aiScan.chipMedAdvice),
                    _FeatureChip(icon: Icons.speed_outlined, label: context.t.aiScan.chipFastAnalysis),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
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
              label: Text(context.t.aiScan.cameraBtn,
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
              label: Text(context.t.aiScan.galleryBtn,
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

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.backgroundSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.accentPrimary),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary),
          ),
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
                borderRadius: BorderRadius.circular(24),
                child: Image.file(imageFile,
                    height: 280,
                    width: double.infinity,
                    fit: BoxFit.cover),
              ),
              Container(
                height: 280,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.6),
                      Colors.black.withValues(alpha: 0.3),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              AnimatedBuilder(
                animation: pulseCtrl,
                builder: (context, child) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentPrimary
                            .withValues(alpha: 0.15 + 0.1 * pulseCtrl.value),
                        border: Border.all(
                          color: AppColors.accentPrimary
                              .withValues(alpha: 0.4 + 0.3 * pulseCtrl.value),
                          width: 2,
                        ),
                      ),
                      child: Icon(Icons.biotech,
                          color: AppColors.accentPrimary
                              .withValues(alpha: 0.7 + 0.3 * pulseCtrl.value),
                          size: 32),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      context.t.aiScan.scanningTitle,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.t.aiScan.scanningSubtitle,
                      style: GoogleFonts.inter(
                          fontSize: 13, color: Colors.white60),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: const LinearProgressIndicator(
              backgroundColor: AppColors.backgroundCard,
              color: AppColors.accentPrimary,
              minHeight: 5,
            ),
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
      await widget.audioService.playTone(widget.result.animal.primaryFrequency);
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
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              children: [
                // Animal PNG image
                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  child: SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: AnimalPlaceholder(
                      emoji: animal.emoji,
                      animalId: animal.id,
                      size: 90,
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
                                fontSize: 22,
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
                          color:
                              AppColors.accentPrimary.withValues(alpha: 0.12),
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
                              context.t.aiScan.recognisedBadge,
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
                    ? context.t.aiScan.stopTone
                    : context.t.aiScan.playTone(hz: animal.hzRangeLabel),
                style: GoogleFonts.inter(
                    fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // ── Medications ────────────────────────────────────────────────
          if (meds.isNotEmpty) ...[
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF388BFD).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.medication_outlined,
                      size: 16, color: Color(0xFF388BFD)),
                ),
                const SizedBox(width: 10),
                Text(
                  context.t.aiScan.medsTitle,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              context.t.aiScan.medsSubtitle,
              style: GoogleFonts.inter(
                  fontSize: 12, color: AppColors.textMuted),
            ),
            const SizedBox(height: 12),
            ...meds.map((med) => _MedTile(med: med)),
            const SizedBox(height: 12),
            // Pharmacy disclaimer
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.danger.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: AppColors.danger.withValues(alpha: 0.25)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: AppColors.danger, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.t.aiScan.disclaimerTitle,
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.danger,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          context.t.aiScan.disclaimerBody,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            height: 1.5,
                            color: AppColors.danger.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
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
                  label: Text(context.t.aiScan.detailsBtn,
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
                  label: Text(context.t.aiScan.retryBtn,
                      style: GoogleFonts.inter(
                          fontSize: 14, color: AppColors.textSecondary)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF388BFD).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.medication,
                size: 16, color: Color(0xFF388BFD)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              med,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: AppColors.textPrimary,
                height: 1.4,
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
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Column(
              children: [
                const Icon(Icons.search_off_rounded,
                    size: 48, color: AppColors.textMuted),
                const SizedBox(height: 16),
                Text(
                  context.t.aiScan.notFoundTitle,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  context.t.aiScan.notFoundSubtitle,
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
            padding: const EdgeInsets.symmetric(vertical: 36),
            decoration: BoxDecoration(
              color: AppColors.danger.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                const Icon(Icons.wifi_off_rounded,
                    size: 44, color: AppColors.danger),
                const SizedBox(height: 12),
                Text(context.t.aiScan.errorTitle,
                    style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.danger)),
                const SizedBox(height: 4),
                Text(context.t.aiScan.errorSubtitle,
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
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
        icon: const Icon(Icons.refresh_rounded,
            size: 20, color: AppColors.textSecondary),
        label: Text(context.t.aiScan.retryBtnFull,
            style: GoogleFonts.inter(
                fontSize: 15, color: AppColors.textSecondary)),
      ),
    );
  }
}
