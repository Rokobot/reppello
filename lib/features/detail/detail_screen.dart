import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/animal_model.dart';
import '../../providers/ad_provider.dart';
import '../../i18n/strings.g.dart';
import '../../providers/animals_provider.dart';
import '../../providers/audio_provider.dart';
import '../../services/audio_service.dart';
import '../../shared/widgets/animal_placeholder.dart';
import '../../shared/widgets/category_chip.dart';
import '../../shared/widgets/danger_badge.dart';
import 'widgets/flash_light_button.dart';
import 'widgets/frequency_slider.dart';
import 'widgets/hz_frequency_bar.dart';
import 'widgets/play_hz_button.dart';
import 'widgets/repel_timer_sheet.dart';
import 'widgets/season_grid.dart';
import 'widgets/waveform_selector.dart';
import '../../core/utils/local_translations.dart';
import '../../core/utils/animal_translations.dart';


class DetailScreen extends ConsumerStatefulWidget {
  final String animalId;

  const DetailScreen({required this.animalId, super.key});

  @override
  ConsumerState<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends ConsumerState<DetailScreen> {
  InterstitialAd? _interstitialAd;
  bool _isInterstitialLoading = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final animals = ref.read(animalsProvider);
      final animal = animals.firstWhere(
        (a) => a.id == widget.animalId,
        orElse: () => animals.first,
      );
      final isAdAnimal = animal.id == 'domestic-cat' ||
          animal.id == 'ant' ||
          animal.id == 'grass-snake' ||
          animal.id == 'domestic-dog';
      if (isAdAnimal) {
        _loadInterstitialAd();
      }
    });
  }

  void _loadInterstitialAd() {
    if (_isInterstitialLoading || _interstitialAd != null) return;
    _isInterstitialLoading = true;

    ref.read(adServiceProvider).loadInterstitialAd(
      onAdLoaded: (ad) {
        if (mounted) {
          setState(() {
            _interstitialAd = ad;
            _isInterstitialLoading = false;
          });
        }
      },
      onAdFailedToLoad: (error) {
        debugPrint('Detail Screen Interstitial Ad failed to load: $error');
        if (mounted) {
          setState(() {
            _isInterstitialLoading = false;
          });
        }
      },
    );
  }

  void _showAdAndOpenBottomSheet(VoidCallback onDone) {
    if (_interstitialAd != null) {
      final ad = _interstitialAd!;
      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _interstitialAd = null;
              _loadInterstitialAd();
            });
            onDone();
          }
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _interstitialAd = null;
              _loadInterstitialAd();
            });
            onDone();
          }
        },
      );
      ad.show();
    } else {
      onDone();
      _loadInterstitialAd();
    }
  }

  @override
  void dispose() {
    ref.read(audioServiceProvider).stopTone(); // Stop audio playback when leaving detail page
    _interstitialAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final animals = ref.watch(animalsProvider);
    final animal = animals.firstWhere(
      (a) => a.id == widget.animalId,
      orElse: () => animals.first,
    );
    final audioService = ref.read(audioServiceProvider);

    final isAdAnimal = animal.id == 'domestic-cat' ||
        animal.id == 'ant' ||
        animal.id == 'grass-snake' ||
        animal.id == 'domestic-dog';

    final buttonText = isAdAnimal
        ? 'Unlock etmək üçün reklam izləməlisiniz'
        : context.t.detail.timerStart;

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: CustomScrollView(
        slivers: [
          _HeroSliverAppBar(animal: animal),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _AnimalHeader(animal: animal),
                const SizedBox(height: 32),
                _SectionTitle(title: context.t.detail.frequencies),
                const SizedBox(height: 16),
                FrequencyBarsSection(frequencies: animal.frequencies),
                const SizedBox(height: 32),
                _SectionTitle(title: context.t.detail.about),
                const SizedBox(height: 12),
                _AboutSection(animal: animal),
                const SizedBox(height: 32),
                _QuickStatsGrid(animal: animal),
                const SizedBox(height: 32),
                _SectionTitle(title: context.t.detail.activeSeason),
                const SizedBox(height: 12),
                SeasonGrid(activeMonths: animal.activeMonths),
                if (animal.topCountries.isNotEmpty) ...[
                  const SizedBox(height: 32),
                  _SectionTitle(title: context.t.detail.topCountries),
                  const SizedBox(height: 12),
                  _TopCountriesSection(animal: animal),
                ],
                if (animal.riskByGroup.isNotEmpty) ...[
                  const SizedBox(height: 32),
                  _SectionTitle(title: context.t.detail.riskGroups),
                  const SizedBox(height: 12),
                  _RiskAnalysisSection(animal: animal),
                ],
                if (animal.funFact.isNotEmpty) ...[
                  const SizedBox(height: 32),
                  _FunFactCard(funFact: AnimalTranslations.translateFunFact(animal)),
                ],
              ]),
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        height: 56,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentPrimary.withValues(alpha: 0.4),
              blurRadius: 16,
              spreadRadius: 0,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () {
            if (isAdAnimal) {
              _showAdAndOpenBottomSheet(() {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (_) => _BottomActionBar(
                    audioService: audioService,
                    animal: animal,
                  ),
                );
              });
            } else {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (_) => _BottomActionBar(
                  audioService: audioService,
                  animal: animal,
                ),
              );
            }
          },
          backgroundColor: AppColors.accentPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          highlightElevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          icon: const Icon(Icons.play_arrow_rounded, size: 24),
          label: Text(
            buttonText,
            style: GoogleFonts.inter(
              fontSize: isAdAnimal ? 12 : 16,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// ── Bottom action bar ─────────────────────────────────────────────────────────

class _BottomActionBar extends ConsumerStatefulWidget {
  final AudioService audioService;
  final AnimalModel animal;

  const _BottomActionBar({
    required this.audioService,
    required this.animal,
  });

  @override
  ConsumerState<_BottomActionBar> createState() => _BottomActionBarState();
}

class _BottomActionBarState extends ConsumerState<_BottomActionBar> {
  Timer? _audioUpdateTimer;
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;
  bool _isBannerLoading = false;

  @override
  void initState() {
    super.initState();
    // Initialize the generator to this animal's primary frequency on entry
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(frequencyGeneratorProvider.notifier).setFrequency(widget.animal.primaryFrequency);
      ref.read(frequencyGeneratorProvider.notifier).setWaveform(WaveformType.sine);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAdaptiveBanner();
  }

  Future<void> _loadAdaptiveBanner() async {
    if (_isBannerLoading || _isBannerAdReady) return;
    _isBannerLoading = true;

    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      MediaQuery.sizeOf(context).width.truncate(),
    );

    if (size == null) {
      _isBannerLoading = false;
      return;
    }

    _bannerAd = ref.read(adServiceProvider).loadBannerAd(
      adSize: size,
      onAdLoaded: () {
        if (mounted) {
          setState(() {
            _isBannerAdReady = true;
            _isBannerLoading = false;
          });
        }
      },
      onAdFailedToLoad: (error) {
        debugPrint('Details sheet banner ad failed to load: $error');
        if (mounted) {
          setState(() {
            _isBannerLoading = false;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _audioUpdateTimer?.cancel();
    _bannerAd?.dispose();
    super.dispose();
  }

  void _onFrequencyChanged(int hz) {
    ref.read(frequencyGeneratorProvider.notifier).setFrequency(hz);
    
    // Live update played audio if currently playing
    if (widget.audioService.isPlaying.value) {
      _audioUpdateTimer?.cancel();
      _audioUpdateTimer = Timer(const Duration(milliseconds: 150), () {
        final generatorState = ref.read(frequencyGeneratorProvider);
        widget.audioService.playTone(
          generatorState.frequency,
          waveType: generatorState.waveform,
        );
      });
    }
  }

  void _onWaveformChanged(WaveformType waveType) {
    ref.read(frequencyGeneratorProvider.notifier).setWaveform(waveType);
    
    // Change active play type immediately if currently playing
    if (widget.audioService.isPlaying.value) {
      final generatorState = ref.read(frequencyGeneratorProvider);
      widget.audioService.playTone(
        generatorState.frequency,
        waveType: waveType,
      );
    }
  }

  void _openTimer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => const RepelTimerSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final generatorState = ref.watch(frequencyGeneratorProvider);
    
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        border: Border(
          top: BorderSide(color: AppColors.borderSubtle),
          left: BorderSide(color: AppColors.borderSubtle),
          right: BorderSide(color: AppColors.borderSubtle),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag handle
            Container(
              width: 36,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: AppColors.textMuted,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Banner Ad
            if (_isBannerAdReady && _bannerAd != null) ...[
              Container(
                alignment: Alignment.center,
                width: _bannerAd!.size.width.toDouble(),
                height: _bannerAd!.size.height.toDouble(),
                child: AdWidget(ad: _bannerAd!),
              ),
              const SizedBox(height: 14),
            ],
            // Waveform Selector
            WaveformSelector(
              selectedType: generatorState.waveform,
              onSelected: _onWaveformChanged,
            ),
            const SizedBox(height: 14),
            // Horizontal Hz slider (full width, 1Hz–20kHz free range)
            HzSlider(
              hz: generatorState.frequency,
              onChanged: _onFrequencyChanged,
            ),
            const SizedBox(height: 14),
            // Play Button
            PlayHzButton(
              audioService: widget.audioService,
              frequencyHz: generatorState.frequency,
              waveType: generatorState.waveform,
            ),
            const SizedBox(height: 10),
            // Timer button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton.icon(
                onPressed: _openTimer,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.borderSubtle),
                  backgroundColor: AppColors.backgroundCard,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.timer_outlined,
                    size: 20, color: AppColors.textSecondary),
                label: Text(
                  context.t.detail.repelTimer,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Flash button (under Timer, full width)
            FlashLightButton(animalId: widget.animal.id),
          ],
        ),
      ),
    );
  }
}

// ── Hero sliver app bar ───────────────────────────────────────────────────────

class _HeroSliverAppBar extends StatelessWidget {
  final AnimalModel animal;
  const _HeroSliverAppBar({required this.animal});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: MediaQuery.of(context).size.height * 0.50,
      pinned: true,
      backgroundColor: AppColors.backgroundPrimary,
      surfaceTintColor: Colors.transparent,
      leading: _BackButton(),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'animal-hero-${animal.id}',
          child: Container(
            color: AppColors.backgroundSurface,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.90,
                height: MediaQuery.of(context).size.width * 0.90,
                child: AnimalPlaceholder(
                  emoji: animal.emoji,
                  size: 180,
                  seed: animal.id.hashCode,
                  animalId: animal.id,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundCard.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: const Icon(Icons.arrow_back_rounded,
              color: AppColors.textPrimary, size: 20),
        ),
      ),
    );
  }
}

class _AnimalHeader extends StatelessWidget {
  final AnimalModel animal;
  const _AnimalHeader({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AnimalTranslations.translateName(animal),
            style: GoogleFonts.spaceGrotesk(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            animal.scientificName,
            style: GoogleFonts.inter(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              CategoryChip(category: animal.category),
              const SizedBox(width: 8),
              DangerBadge(level: animal.dangerLevel),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: GoogleFonts.spaceGrotesk(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  final AnimalModel animal;
  const _AboutSection({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Text(
      AnimalTranslations.translateDescription(animal),
      style: GoogleFonts.inter(
        fontSize: 15,
        height: 1.6,
        color: AppColors.textSecondary,
      ),
    );
  }
}

class _FunFactCard extends StatelessWidget {
  final String funFact;
  const _FunFactCard({required this.funFact});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accentSecondary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: AppColors.accentSecondary.withValues(alpha: 0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lightbulb_outline,
              color: AppColors.accentSecondary, size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              funFact,
              style: GoogleFonts.inter(
                fontSize: 14,
                height: 1.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top Countries Section ───────────────────────────────────────────────────

class _TopCountriesSection extends StatelessWidget {
  final AnimalModel animal;
  const _TopCountriesSection({required this.animal});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: animal.topCountries.length,
        separatorBuilder: (context, index) => const Divider(
          color: AppColors.borderSubtle,
          height: 1,
          indent: 20,
          endIndent: 20,
        ),
        itemBuilder: (context, index) {
          final country = animal.topCountries[index];
          final flag = country['flag'] as String? ?? '🏳️';
          final name = country['name'] as String? ?? '';
          final prevalence = (country['prevalence'] as num? ?? 0.0).toDouble();

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Row(
              children: [
                Text(
                  flag,
                  style: const TextStyle(fontSize: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    LocalTranslations.translateCountry(context, name),
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${(prevalence * 100).toInt()}%',
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accentSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 80,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.borderSubtle,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: prevalence,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.accentSecondary,
                                  Color(0xFF58A6FF),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Risk Analysis Section ────────────────────────────────────────────────────

class _RiskAnalysisSection extends StatelessWidget {
  final AnimalModel animal;
  const _RiskAnalysisSection({required this.animal});

  @override
  Widget build(BuildContext context) {
    String highestGroup = 'adults';
    double highestVal = 0.0;
    animal.riskByGroup.forEach((group, val) {
      if (val > highestVal) {
        highestVal = val;
        highestGroup = group;
      }
    });

    final tr = context.t.detail;

    String getGroupLabel(String key) {
      return switch (key) {
        'children' => tr.riskChildren,
        'elderly' => tr.riskElderly,
        'adults' => tr.riskAdults,
        'outdoors' => tr.riskOutdoors,
        _ => key,
      };
    }

    IconData getGroupIcon(String key) {
      return switch (key) {
        'children' => Icons.child_care_rounded,
        'elderly' => Icons.elderly_rounded,
        'adults' => Icons.person_rounded,
        'outdoors' => Icons.forest_outlined,
        _ => Icons.warning_amber_rounded,
      };
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.danger.withValues(alpha: 0.15),
                AppColors.danger.withValues(alpha: 0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.danger.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.danger.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.gpp_maybe_rounded,
                  color: AppColors.danger,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.t.detail.dangerHigh.toUpperCase(),
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.danger,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${getGroupLabel(highestGroup)} (${(highestVal * 100).toInt()}% Risk)',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            children: [
              for (final (index, entry) in animal.riskByGroup.entries.indexed) ...[
                if (index > 0) const SizedBox(height: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          getGroupIcon(entry.key),
                          size: 18,
                          color: entry.key == highestGroup ? AppColors.danger : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          getGroupLabel(entry.key),
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: entry.key == highestGroup ? FontWeight.w600 : FontWeight.w500,
                            color: entry.key == highestGroup ? AppColors.textPrimary : AppColors.textSecondary,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${(entry.value * 100).toInt()}%',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: entry.key == highestGroup ? AppColors.danger : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      height: 6,
                      decoration: BoxDecoration(
                        color: AppColors.borderSubtle,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: entry.value,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: entry.key == highestGroup
                                    ? [AppColors.danger, const Color(0xFFFF7B72)]
                                    : [AppColors.textSecondary, AppColors.textMuted],
                              ),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

// ── Quick Stats Grid ─────────────────────────────────────────────────────────

class _QuickStatsGrid extends StatelessWidget {
  final AnimalModel animal;
  const _QuickStatsGrid({required this.animal});

  String _translateContinent(BuildContext context, String continent) {
    final locale = LocaleSettings.currentLocale;
    final Map<String, Map<AppLocale, String>> dict = {
      'Europe': {
        AppLocale.en: 'Europe',
        AppLocale.az: 'Avropa',
        AppLocale.tr: 'Avrupa',
        AppLocale.ru: 'Европа',
        AppLocale.de: 'Europa',
        AppLocale.fr: 'Europe',
        AppLocale.es: 'Europa',
        AppLocale.it: 'Europa',
        AppLocale.pt: 'Europa',
        AppLocale.zh: '欧洲',
        AppLocale.ar: 'أوروبا',
      },
      'Asia': {
        AppLocale.en: 'Asia',
        AppLocale.az: 'Asiya',
        AppLocale.tr: 'Asya',
        AppLocale.ru: 'Азия',
        AppLocale.de: 'Asien',
        AppLocale.fr: 'Asie',
        AppLocale.es: 'Asia',
        AppLocale.it: 'Asia',
        AppLocale.pt: 'Ásia',
        AppLocale.zh: '亚洲',
        AppLocale.ar: 'آسيا',
      },
      'Africa': {
        AppLocale.en: 'Africa',
        AppLocale.az: 'Afrika',
        AppLocale.tr: 'Afrika',
        AppLocale.ru: 'Африка',
        AppLocale.de: 'Afrika',
        AppLocale.fr: 'Afrique',
        AppLocale.es: 'África',
        AppLocale.it: 'Africa',
        AppLocale.pt: 'África',
        AppLocale.zh: '非洲',
        AppLocale.ar: 'أفريقيا',
      },
      'North America': {
        AppLocale.en: 'North America',
        AppLocale.az: 'Şimali Amerika',
        AppLocale.tr: 'Kuzey Amerika',
        AppLocale.ru: 'Северная Америка',
        AppLocale.de: 'Nordamerika',
        AppLocale.fr: 'Amérique du Nord',
        AppLocale.es: 'América del Norte',
        AppLocale.it: 'America del Nord',
        AppLocale.pt: 'América do Norte',
        AppLocale.zh: '北美洲',
        AppLocale.ar: 'أمريكا الشمالية',
      },
      'South America': {
        AppLocale.en: 'South America',
        AppLocale.az: 'Cənubi Amerika',
        AppLocale.tr: 'Güney Amerika',
        AppLocale.ru: 'Южная Америка',
        AppLocale.de: 'Südamerika',
        AppLocale.fr: 'Amérique du Sud',
        AppLocale.es: 'América del Sur',
        AppLocale.it: 'America del Sud',
        AppLocale.pt: 'América do Sul',
        AppLocale.zh: '南美洲',
        AppLocale.ar: 'أمريكا الجنوبية',
      },
      'Australia': {
        AppLocale.en: 'Australia',
        AppLocale.az: 'Avstraliya',
        AppLocale.tr: 'Avustralya',
        AppLocale.ru: 'Австралия',
        AppLocale.de: 'Australien',
        AppLocale.fr: 'Australie',
        AppLocale.es: 'Australia',
        AppLocale.it: 'Australia',
        AppLocale.pt: 'Austrália',
        AppLocale.zh: '大洋洲',
        AppLocale.ar: 'أستراليا',
      },
      'Americas': {
        AppLocale.en: 'Americas',
        AppLocale.az: 'Amerika qitəsi',
        AppLocale.tr: 'Amerika',
        AppLocale.ru: 'Америка',
        AppLocale.de: 'Amerika',
        AppLocale.fr: 'Amériques',
        AppLocale.es: 'América',
        AppLocale.it: 'Americhe',
        AppLocale.pt: 'Américas',
        AppLocale.zh: '美洲',
        AppLocale.ar: 'الأمriكتين', // fixed typo
      },
      'Eurasia': {
        AppLocale.en: 'Eurasia',
        AppLocale.az: 'Avrasiya',
        AppLocale.tr: 'Avrasya',
        AppLocale.ru: 'Евразия',
        AppLocale.de: 'Eurasien',
        AppLocale.fr: 'Eurasie',
        AppLocale.es: 'Eurasia',
        AppLocale.it: 'Eurasia',
        AppLocale.pt: 'Eurásia',
        AppLocale.zh: '欧亚大陆',
        AppLocale.ar: 'أوراسيا',
      }
    };

    return dict[continent]?[locale] ?? continent;
  }

  List<String> _getVulnerableAgeKeys(AnimalModel animal) {
    final List<String> keys = [];
    
    if ((animal.riskByGroup['children'] ?? 0.0) >= 0.70) {
      keys.add('children');
    }
    if ((animal.riskByGroup['elderly'] ?? 0.0) >= 0.70) {
      keys.add('elderly');
    }
    if ((animal.riskByGroup['adults'] ?? 0.0) >= 0.70) {
      keys.add('adults');
    }
    
    if (keys.isEmpty) {
      String highest = 'adults';
      double maxVal = 0.0;
      animal.riskByGroup.forEach((key, val) {
        if (key != 'outdoors' && val > maxVal) {
          maxVal = val;
          highest = key;
        }
      });
      keys.add(highest);
    }
    return keys;
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.t.detail;
    final vulnKeys = _getVulnerableAgeKeys(animal);

    String getAgeLabel(String key) {
      return switch (key) {
        'children' => tr.riskChildren,
        'elderly' => tr.riskElderly,
        'adults' => tr.riskAdults,
        _ => key,
      };
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.public_rounded,
                        color: AppColors.accentSecondary,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          tr.mainContinents,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: animal.continents.map((continent) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentSecondary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.accentSecondary.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          _translateContinent(context, continent),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.accentSecondary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.shield_outlined,
                        color: AppColors.danger,
                        size: 16,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          tr.dangerousAgeGroups,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: vulnKeys.map((key) {
                      final riskVal = animal.riskByGroup[key] ?? 0.0;
                      final isHigh = riskVal >= 0.8;
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isHigh
                              ? AppColors.danger.withValues(alpha: 0.08)
                              : AppColors.borderSubtle,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isHigh
                                ? AppColors.danger.withValues(alpha: 0.3)
                                : AppColors.borderSubtle,
                          ),
                        ),
                        child: Text(
                          getAgeLabel(key),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isHigh ? AppColors.danger : AppColors.textSecondary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
