import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../i18n/strings.g.dart';
import '../../providers/ad_provider.dart';
import '../../providers/animals_provider.dart';
import '../../providers/location_provider.dart';
import 'widgets/animal_card.dart';
import 'widgets/card_navigation_buttons.dart';

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends ConsumerState<DiscoverScreen> {
  final _controller = CardSwiperController();
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;
  bool _isAdLoading = false;
  static bool _hasShownStartupAd = false;

  @override
  void initState() {
    super.initState();
    if (!_hasShownStartupAd) {
      _hasShownStartupAd = true;
      _showStartupAd();
    }
  }

  void _showStartupAd() {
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
        debugPrint('Startup interstitial ad failed to load: $error');
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadAdaptiveBanner();
  }

  Future<void> _loadAdaptiveBanner() async {
    if (_isAdLoading || _isBannerAdReady) return;
    _isAdLoading = true;

    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
      MediaQuery.sizeOf(context).width.truncate(),
    );

    if (size == null) {
      _isAdLoading = false;
      return;
    }

    _bannerAd = ref.read(adServiceProvider).loadBannerAd(
      adSize: size,
      onAdLoaded: () {
        if (mounted) {
          setState(() {
            _isBannerAdReady = true;
            _isAdLoading = false;
          });
        }
      },
      onAdFailedToLoad: (error) {
        debugPrint('Discover banner ad failed to load: $error');
        if (mounted) {
          setState(() {
            _isAdLoading = false;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _bannerAd?.dispose();
    super.dispose();
  }

  bool _onSwipe(
      int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    if (currentIndex != null) {
      ref.read(currentCardIndexProvider.notifier).state = currentIndex;
    }
    return true;
  }

  bool _onUndo(
      int? previousIndex, int currentIndex, CardSwiperDirection direction) {
    ref.read(currentCardIndexProvider.notifier).state = currentIndex;
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final animals = ref.watch(animalsProvider);
    final currentIndex = ref.watch(currentCardIndexProvider);

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: CardSwiper(
                  controller: _controller,
                  cardsCount: animals.length,
                  isLoop: false,
                  numberOfCardsDisplayed: 3,
                  backCardOffset: const Offset(0, -16),
                  scale: 0.92,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  cardBuilder: (context, index, horizontalPct, verticalPct) =>
                      AnimalCard(animal: animals[index]),
                  onSwipe: _onSwipe,
                  onUndo: _onUndo,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 12, top: 8),
              child: CardNavigationButtons(
                controller: _controller,
                currentIndex: currentIndex,
                totalCount: animals.length,
              ),
            ),
            if (_isBannerAdReady && _bannerAd != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  alignment: Alignment.center,
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationAsync = ref.watch(userLocationProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.t.app.name,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                context.t.discover.title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
          const Spacer(),
          // Location Display
          locationAsync.when(
            data: (loc) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_on_rounded,
                    color: AppColors.accentSecondary,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${loc['city']}, ${loc['country']}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            loading: () => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    width: 12,
                    height: 12,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.accentSecondary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    context.t.discover.loading,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            error: (err, stack) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.borderSubtle),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.location_off_rounded,
                    color: AppColors.danger,
                    size: 16,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    context.t.discover.locationFallback,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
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
