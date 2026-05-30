import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../i18n/strings.g.dart';
import '../../providers/ad_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  BannerAd? _bannerAd;
  bool _isBannerAdReady = false;
  bool _isBannerLoading = false;

  InterstitialAd? _interstitialAd;
  bool _isInterstitialLoading = false;

  @override
  void initState() {
    super.initState();
    _loadInterstitialAd();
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
        debugPrint('Settings banner ad failed to load: $error');
        if (mounted) {
          setState(() {
            _isBannerLoading = false;
          });
        }
      },
    );
  }

  void _loadInterstitialAd() {
    if (_isInterstitialLoading || _interstitialAd != null) return;
    _isInterstitialLoading = true;

    ref.read(adServiceProvider).loadInterstitialAd(
      onAdLoaded: (ad) {
        if (!mounted) {
          ad.dispose();
          return;
        }
        setState(() {
          _interstitialAd = ad;
          _isInterstitialLoading = false;
        });
      },
      onAdFailedToLoad: (error) {
        debugPrint('Settings interstitial ad failed to load: $error');
        if (mounted) {
          setState(() {
            _isInterstitialLoading = false;
          });
        }
      },
    );
  }

  void _showLanguageAdAndPicker() {
    if (_interstitialAd != null) {
      final ad = _interstitialAd!;
      ad.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
          ad.dispose();
          _interstitialAd = null;
          _loadInterstitialAd();
          _showLanguagePicker();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
          ad.dispose();
          _interstitialAd = null;
          _loadInterstitialAd();
          _showLanguagePicker();
        },
      );
      ad.show();
    } else {
      _showLanguagePicker();
      _loadInterstitialAd();
    }
  }

  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => const _LanguagePickerSheet(),
    );
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                tr.settings.title,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 32),
              if (_isBannerAdReady && _bannerAd != null) ...[
                Container(
                  alignment: Alignment.center,
                  width: _bannerAd!.size.width.toDouble(),
                  height: _bannerAd!.size.height.toDouble(),
                  child: AdWidget(ad: _bannerAd!),
                ),
                const SizedBox(height: 16),
              ],
              _AppInfoCard(),
              const SizedBox(height: 16),
              _ThemeSection(),
              const SizedBox(height: 16),
              _AudioSection(),
              const SizedBox(height: 16),
              _LanguageSection(
                onTap: _showLanguageAdAndPicker,
              ),
              const SizedBox(height: 32),
              _Footer(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ── App info ──────────────────────────────────────────────────────────────────

class _AppInfoCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Image.asset(
                'assets/logo/playstore.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr.app.name,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                '${tr.settings.version} 1.0',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Sections ──────────────────────────────────────────────────────────────────

class _ThemeSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return _SettingsGroup(
      title: tr.settings.appearanceSection,
      children: [
        _SettingsTile(
          icon: Icons.dark_mode_outlined,
          title: tr.settings.darkMode,
          subtitle: tr.settings.darkModeSubtitle,
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accentPrimary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              tr.settings.darkModeActive,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.accentPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AudioSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return _SettingsGroup(
      title: tr.settings.audioSection,
      children: [
        _SettingsTile(
          icon: Icons.volume_up_outlined,
          title: tr.settings.tonePlacback,
          subtitle: tr.settings.tonePlaybackSubtitle,
        ),
        _SettingsTile(
          icon: Icons.loop_outlined,
          title: tr.settings.loopMode,
          subtitle: tr.settings.loopModeSubtitle,
        ),
      ],
    );
  }
}

class _LanguageSection extends StatelessWidget {
  final VoidCallback onTap;

  const _LanguageSection({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    final currentLocale = LocaleSettings.currentLocale;

    return _SettingsGroup(
      title: tr.settings.languageSection,
      children: [
        _SettingsTile(
          icon: Icons.language_outlined,
          title: tr.settings.language,
          subtitle: tr.settings.languageSubtitle,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _localeLabel(currentLocale).flag,
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(width: 6),
              Text(
                _localeLabel(currentLocale).native,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right,
                  color: AppColors.textMuted, size: 18),
            ],
          ),
          onTap: onTap,
        ),
      ],
    );
  }
}

// ── Language picker ───────────────────────────────────────────────────────────

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet();

  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    final current = LocaleSettings.currentLocale;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.textMuted,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: Text(
              tr.settings.language,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const Divider(color: AppColors.borderSubtle, height: 1),
          Flexible(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: AppLocale.values.length,
              itemBuilder: (context, i) {
                final locale = AppLocale.values[i];
                final meta = _localeLabel(locale);
                final isSelected = locale == current;

                return ListTile(
                  leading: Text(meta.flag,
                      style: const TextStyle(fontSize: 24)),
                  title: Text(
                    meta.native,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    meta.english,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle_rounded,
                          color: AppColors.accentPrimary, size: 22)
                      : null,
                  onTap: () async {
                    Navigator.of(context).pop();
                    LocaleSettings.setLocale(locale);
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setString(
                        'selected_locale', locale.languageCode);
                  },
                );
              },
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 8),
        ],
      ),
    );
  }
}

// ── Locale metadata ───────────────────────────────────────────────────────────

class _LocaleMeta {
  final String flag;
  final String native;
  final String english;

  const _LocaleMeta(this.flag, this.native, this.english);
}

_LocaleMeta _localeLabel(AppLocale locale) => switch (locale) {
      AppLocale.az => const _LocaleMeta('🇦🇿', 'Azərbaycan', 'Azerbaijani'),
      AppLocale.tr => const _LocaleMeta('🇹🇷', 'Türkçe', 'Turkish'),
      AppLocale.ru => const _LocaleMeta('🇷🇺', 'Русский', 'Russian'),
      AppLocale.en => const _LocaleMeta('🇬🇧', 'English', 'English'),
      AppLocale.zh => const _LocaleMeta('🇨🇳', '中文', 'Chinese'),
      AppLocale.fr => const _LocaleMeta('🇫🇷', 'Français', 'French'),
      AppLocale.es => const _LocaleMeta('🇪🇸', 'Español', 'Spanish'),
      AppLocale.de => const _LocaleMeta('🇩🇪', 'Deutsch', 'German'),
      AppLocale.it => const _LocaleMeta('🇮🇹', 'Italiano', 'Italian'),
      AppLocale.pt => const _LocaleMeta('🇧🇷', 'Português', 'Portuguese'),
      AppLocale.ar => const _LocaleMeta('🇸🇦', 'العربية', 'Arabic'),
    };

// ── Shared layout primitives ──────────────────────────────────────────────────

class _SettingsGroup extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsGroup({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.0,
              color: AppColors.textMuted,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderSubtle),
          ),
          child: Column(
            children: children.indexed
                .map((entry) => Column(
                      children: [
                        entry.$2,
                        if (entry.$1 < children.length - 1)
                          const Divider(
                            height: 1,
                            color: AppColors.borderSubtle,
                            indent: 56,
                          ),
                      ],
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: AppColors.textSecondary, size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 12),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final tr = context.t;
    return Center(
      child: Text(
        tr.settings.footer,
        style: GoogleFonts.inter(fontSize: 13, color: AppColors.textMuted),
      ),
    );
  }
}
