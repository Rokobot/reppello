/// Generated file. Do not edit.
///
/// Original: lib/i18n
/// To regenerate, run: `dart run slang`
///
/// Locales: 11
/// Strings: 825 (75 per locale)
///
/// Built on 2026-05-29 at 21:24 UTC

// coverage:ignore-file
// ignore_for_file: type=lint

import 'package:flutter/widgets.dart';
import 'package:slang/builder/model/node.dart';
import 'package:slang_flutter/slang_flutter.dart';
export 'package:slang_flutter/slang_flutter.dart';

const AppLocale _baseLocale = AppLocale.en;

/// Supported locales, see extension methods below.
///
/// Usage:
/// - LocaleSettings.setLocale(AppLocale.en) // set locale
/// - Locale locale = AppLocale.en.flutterLocale // get flutter locale from enum
/// - if (LocaleSettings.currentLocale == AppLocale.en) // locale check
enum AppLocale with BaseAppLocale<AppLocale, Translations> {
	en(languageCode: 'en', build: Translations.build),
	ar(languageCode: 'ar', build: _StringsAr.build),
	az(languageCode: 'az', build: _StringsAz.build),
	de(languageCode: 'de', build: _StringsDe.build),
	es(languageCode: 'es', build: _StringsEs.build),
	fr(languageCode: 'fr', build: _StringsFr.build),
	it(languageCode: 'it', build: _StringsIt.build),
	pt(languageCode: 'pt', build: _StringsPt.build),
	ru(languageCode: 'ru', build: _StringsRu.build),
	tr(languageCode: 'tr', build: _StringsTr.build),
	zh(languageCode: 'zh', build: _StringsZh.build);

	const AppLocale({required this.languageCode, this.scriptCode, this.countryCode, required this.build}); // ignore: unused_element

	@override final String languageCode;
	@override final String? scriptCode;
	@override final String? countryCode;
	@override final TranslationBuilder<AppLocale, Translations> build;

	/// Gets current instance managed by [LocaleSettings].
	Translations get translations => LocaleSettings.instance.translationMap[this]!;
}

/// Method A: Simple
///
/// No rebuild after locale change.
/// Translation happens during initialization of the widget (call of t).
/// Configurable via 'translate_var'.
///
/// Usage:
/// String a = t.someKey.anotherKey;
/// String b = t['someKey.anotherKey']; // Only for edge cases!
Translations get t => LocaleSettings.instance.currentTranslations;

/// Method B: Advanced
///
/// All widgets using this method will trigger a rebuild when locale changes.
/// Use this if you have e.g. a settings page where the user can select the locale during runtime.
///
/// Step 1:
/// wrap your App with
/// TranslationProvider(
/// 	child: MyApp()
/// );
///
/// Step 2:
/// final t = Translations.of(context); // Get t variable.
/// String a = t.someKey.anotherKey; // Use t variable.
/// String b = t['someKey.anotherKey']; // Only for edge cases!
class TranslationProvider extends BaseTranslationProvider<AppLocale, Translations> {
	TranslationProvider({required super.child}) : super(settings: LocaleSettings.instance);

	static InheritedLocaleData<AppLocale, Translations> of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context);
}

/// Method B shorthand via [BuildContext] extension method.
/// Configurable via 'translate_var'.
///
/// Usage (e.g. in a widget's build method):
/// context.t.someKey.anotherKey
extension BuildContextTranslationsExtension on BuildContext {
	Translations get t => TranslationProvider.of(this).translations;
}

/// Manages all translation instances and the current locale
class LocaleSettings extends BaseFlutterLocaleSettings<AppLocale, Translations> {
	LocaleSettings._() : super(utils: AppLocaleUtils.instance);

	static final instance = LocaleSettings._();

	// static aliases (checkout base methods for documentation)
	static AppLocale get currentLocale => instance.currentLocale;
	static Stream<AppLocale> getLocaleStream() => instance.getLocaleStream();
	static AppLocale setLocale(AppLocale locale, {bool? listenToDeviceLocale = false}) => instance.setLocale(locale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale setLocaleRaw(String rawLocale, {bool? listenToDeviceLocale = false}) => instance.setLocaleRaw(rawLocale, listenToDeviceLocale: listenToDeviceLocale);
	static AppLocale useDeviceLocale() => instance.useDeviceLocale();
	@Deprecated('Use [AppLocaleUtils.supportedLocales]') static List<Locale> get supportedLocales => instance.supportedLocales;
	@Deprecated('Use [AppLocaleUtils.supportedLocalesRaw]') static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
	static void setPluralResolver({String? language, AppLocale? locale, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver}) => instance.setPluralResolver(
		language: language,
		locale: locale,
		cardinalResolver: cardinalResolver,
		ordinalResolver: ordinalResolver,
	);
}

/// Provides utility functions without any side effects.
class AppLocaleUtils extends BaseAppLocaleUtils<AppLocale, Translations> {
	AppLocaleUtils._() : super(baseLocale: _baseLocale, locales: AppLocale.values);

	static final instance = AppLocaleUtils._();

	// static aliases (checkout base methods for documentation)
	static AppLocale parse(String rawLocale) => instance.parse(rawLocale);
	static AppLocale parseLocaleParts({required String languageCode, String? scriptCode, String? countryCode}) => instance.parseLocaleParts(languageCode: languageCode, scriptCode: scriptCode, countryCode: countryCode);
	static AppLocale findDeviceLocale() => instance.findDeviceLocale();
	static List<Locale> get supportedLocales => instance.supportedLocales;
	static List<String> get supportedLocalesRaw => instance.supportedLocalesRaw;
}

// translations

// Path: <root>
class Translations implements BaseTranslations<AppLocale, Translations> {
	/// Returns the current translations of the given [context].
	///
	/// Usage:
	/// final t = Translations.of(context);
	static Translations of(BuildContext context) => InheritedLocaleData.of<AppLocale, Translations>(context).translations;

	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	Translations.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.en,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <en>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	dynamic operator[](String key) => $meta.getTranslation(key);

	late final Translations _root = this; // ignore: unused_field

	// Translations
	late final _StringsAppEn app = _StringsAppEn._(_root);
	late final _StringsNavEn nav = _StringsNavEn._(_root);
	late final _StringsDiscoverEn discover = _StringsDiscoverEn._(_root);
	late final _StringsSearchEn search = _StringsSearchEn._(_root);
	late final _StringsDetailEn detail = _StringsDetailEn._(_root);
	late final _StringsMapEn map = _StringsMapEn._(_root);
	late final _StringsSettingsEn settings = _StringsSettingsEn._(_root);
	late final _StringsCategoriesEn categories = _StringsCategoriesEn._(_root);
	late final _StringsMonthsEn months = _StringsMonthsEn._(_root);
}

// Path: app
class _StringsAppEn {
	_StringsAppEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get name => 'Repello';
	String get tagline => 'Protect with Hz, stay in nature';
}

// Path: nav
class _StringsNavEn {
	_StringsNavEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get discover => 'Discover';
	String get search => 'Search';
	String get map => 'Map';
	String get settings => 'Settings';
}

// Path: discover
class _StringsDiscoverEn {
	_StringsDiscoverEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Today\'s hazards';
	String get swipeHint => 'Swipe for next';
	String get tapHint => 'Tap for details';
}

// Path: search
class _StringsSearchEn {
	_StringsSearchEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get placeholder => 'Search animals...';
	String get noResults => 'No animals found';
	String get filterAll => 'All';
	String get filterInsects => 'Insects';
	String get filterReptiles => 'Reptiles';
	String get filterMammals => 'Mammals';
	String get filterCanines => 'Canines';
	String get filterFelines => 'Felines';
}

// Path: detail
class _StringsDetailEn {
	_StringsDetailEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get frequencies => 'Repelling Frequencies';
	String get about => 'About this animal';
	String get activeSeason => 'Active Season';
	String get playTone => 'Play Hz Tone';
	String get stopTone => 'Stop';
	String get dangerLow => 'Low Danger';
	String get dangerMedium => 'Medium Danger';
	String get dangerHigh => 'High Danger';
	String get funFact => 'Fun Fact';
	String get flashDistract => 'Flash to Distract';
	String get flashStop => 'Stop Flash';
	String get flashUnavailable => 'Torch not available on this device';
	String get topCountries => 'Top Countries';
	String get riskGroups => 'Risk by Group';
	String get riskChildren => 'Children';
	String get riskElderly => 'Elderly';
	String get riskAdults => 'Adults';
	String get riskOutdoors => 'Outdoors';
	String get mainContinents => 'Main Continents';
	String get dangerousAgeGroups => 'Vulnerable Age Groups';
}

// Path: map
class _StringsMapEn {
	_StringsMapEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Habitat Map';
	String get viewDetails => 'View Details';
	String get searchAnimal => 'Search animal';
	String get filterLabel => 'Category';
	String get clusterLabel => 'animals';
}

// Path: settings
class _StringsSettingsEn {
	_StringsSettingsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get title => 'Settings';
	String get language => 'Language';
	String get languageSubtitle => 'Select app language';
	String get about => 'About';
	String get version => 'Version';
	String get appearanceSection => 'APPEARANCE';
	String get darkMode => 'Dark Mode';
	String get darkModeSubtitle => 'Always on — optimised for outdoor use';
	String get darkModeActive => 'Active';
	String get audioSection => 'AUDIO';
	String get tonePlacback => 'Tone playback';
	String get tonePlaybackSubtitle => 'Pure sine wave at primary repel frequency';
	String get loopMode => 'Loop mode';
	String get loopModeSubtitle => 'Seamlessly loops until stopped';
	String get languageSection => 'LANGUAGE';
	String get footer => 'Built for nature lovers 🌿';
}

// Path: categories
class _StringsCategoriesEn {
	_StringsCategoriesEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get insect => 'Insect';
	String get reptile => 'Reptile';
	String get mammal => 'Mammal';
	String get canine => 'Canine';
	String get feline => 'Feline';
}

// Path: months
class _StringsMonthsEn {
	_StringsMonthsEn._(this._root);

	final Translations _root; // ignore: unused_field

	// Translations
	String get jan => 'Jan';
	String get feb => 'Feb';
	String get mar => 'Mar';
	String get apr => 'Apr';
	String get may => 'May';
	String get jun => 'Jun';
	String get jul => 'Jul';
	String get aug => 'Aug';
	String get sep => 'Sep';
	String get oct => 'Oct';
	String get nov => 'Nov';
	String get dec => 'Dec';
}

// Path: <root>
class _StringsAr implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsAr.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.ar,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ar>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsAr _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppAr app = _StringsAppAr._(_root);
	@override late final _StringsNavAr nav = _StringsNavAr._(_root);
	@override late final _StringsDiscoverAr discover = _StringsDiscoverAr._(_root);
	@override late final _StringsSearchAr search = _StringsSearchAr._(_root);
	@override late final _StringsDetailAr detail = _StringsDetailAr._(_root);
	@override late final _StringsMapAr map = _StringsMapAr._(_root);
	@override late final _StringsSettingsAr settings = _StringsSettingsAr._(_root);
	@override late final _StringsCategoriesAr categories = _StringsCategoriesAr._(_root);
	@override late final _StringsMonthsAr months = _StringsMonthsAr._(_root);
}

// Path: app
class _StringsAppAr implements _StringsAppEn {
	_StringsAppAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get name => 'ريبيلو';
	@override String get tagline => 'احمِ بالهرتز، ابقَ في الطبيعة';
}

// Path: nav
class _StringsNavAr implements _StringsNavEn {
	_StringsNavAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get discover => 'اكتشف';
	@override String get search => 'بحث';
	@override String get map => 'خريطة';
	@override String get settings => 'الإعدادات';
}

// Path: discover
class _StringsDiscoverAr implements _StringsDiscoverEn {
	_StringsDiscoverAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'مخاطر اليوم';
	@override String get swipeHint => 'اسحب للتالي';
	@override String get tapHint => 'انقر للتفاصيل';
}

// Path: search
class _StringsSearchAr implements _StringsSearchEn {
	_StringsSearchAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'ابحث عن حيوان...';
	@override String get noResults => 'لم يتم العثور على حيوانات';
	@override String get filterAll => 'الكل';
	@override String get filterInsects => 'الحشرات';
	@override String get filterReptiles => 'الزواحف';
	@override String get filterMammals => 'الثدييات';
	@override String get filterCanines => 'الكلاب';
	@override String get filterFelines => 'القطط';
}

// Path: detail
class _StringsDetailAr implements _StringsDetailEn {
	_StringsDetailAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'ترددات الطرد';
	@override String get about => 'عن هذا الحيوان';
	@override String get activeSeason => 'الموسم النشط';
	@override String get playTone => 'تشغيل نبرة هرتز';
	@override String get stopTone => 'إيقاف';
	@override String get dangerLow => 'خطر منخفض';
	@override String get dangerMedium => 'خطر متوسط';
	@override String get dangerHigh => 'خطر مرتفع';
	@override String get funFact => 'حقيقة ممتعة';
	@override String get flashDistract => 'وميض لتشتيت الانتباه';
	@override String get flashStop => 'إيقاف الوميض';
	@override String get flashUnavailable => 'المصباح غير متاح على هذا الجهاز';
	@override String get topCountries => 'أكثر الدول انتشاراً';
	@override String get riskGroups => 'المخاطر حسب الفئة';
	@override String get riskChildren => 'الأطفال';
	@override String get riskElderly => 'كبار السن';
	@override String get riskAdults => 'البالغون';
	@override String get riskOutdoors => 'في الهواء الطلق';
	@override String get mainContinents => 'القارات الرئيسية';
	@override String get dangerousAgeGroups => 'الفئات العمرية الضعيفة';
}

// Path: map
class _StringsMapAr implements _StringsMapEn {
	_StringsMapAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'خريطة الموئل';
	@override String get viewDetails => 'عرض التفاصيل';
	@override String get searchAnimal => 'ابحث عن حيوان';
	@override String get filterLabel => 'الفئة';
	@override String get clusterLabel => 'حيوانات';
}

// Path: settings
class _StringsSettingsAr implements _StringsSettingsEn {
	_StringsSettingsAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get title => 'الإعدادات';
	@override String get language => 'اللغة';
	@override String get languageSubtitle => 'اختر لغة التطبيق';
	@override String get about => 'حول';
	@override String get version => 'الإصدار';
	@override String get appearanceSection => 'المظهر';
	@override String get darkMode => 'الوضع الداكن';
	@override String get darkModeSubtitle => 'دائماً مفعّل — محسّن للاستخدام في الهواء الطلق';
	@override String get darkModeActive => 'نشط';
	@override String get audioSection => 'الصوت';
	@override String get tonePlacback => 'تشغيل النغمة';
	@override String get tonePlaybackSubtitle => 'موجة جيبية نقية عند تردد الطرد الرئيسي';
	@override String get loopMode => 'وضع التكرار';
	@override String get loopModeSubtitle => 'يتكرّر بسلاسة حتى يتوقف';
	@override String get languageSection => 'اللغة';
	@override String get footer => 'صُنع لعشاق الطبيعة 🌿';
}

// Path: categories
class _StringsCategoriesAr implements _StringsCategoriesEn {
	_StringsCategoriesAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get insect => 'حشرة';
	@override String get reptile => 'زاحف';
	@override String get mammal => 'ثديي';
	@override String get canine => 'كلب';
	@override String get feline => 'قط';
}

// Path: months
class _StringsMonthsAr implements _StringsMonthsEn {
	_StringsMonthsAr._(this._root);

	@override final _StringsAr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'يناير';
	@override String get feb => 'فبراير';
	@override String get mar => 'مارس';
	@override String get apr => 'أبريل';
	@override String get may => 'مايو';
	@override String get jun => 'يونيو';
	@override String get jul => 'يوليو';
	@override String get aug => 'أغسطس';
	@override String get sep => 'سبتمبر';
	@override String get oct => 'أكتوبر';
	@override String get nov => 'نوفمبر';
	@override String get dec => 'ديسمبر';
}

// Path: <root>
class _StringsAz implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsAz.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.az,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <az>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsAz _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppAz app = _StringsAppAz._(_root);
	@override late final _StringsNavAz nav = _StringsNavAz._(_root);
	@override late final _StringsDiscoverAz discover = _StringsDiscoverAz._(_root);
	@override late final _StringsSearchAz search = _StringsSearchAz._(_root);
	@override late final _StringsDetailAz detail = _StringsDetailAz._(_root);
	@override late final _StringsMapAz map = _StringsMapAz._(_root);
	@override late final _StringsSettingsAz settings = _StringsSettingsAz._(_root);
	@override late final _StringsCategoriesAz categories = _StringsCategoriesAz._(_root);
	@override late final _StringsMonthsAz months = _StringsMonthsAz._(_root);
}

// Path: app
class _StringsAppAz implements _StringsAppEn {
	_StringsAppAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Tezliklə qoruyun, təbiətdə qalın';
}

// Path: nav
class _StringsNavAz implements _StringsNavEn {
	_StringsNavAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Kəşfet';
	@override String get search => 'Axtar';
	@override String get map => 'Xəritə';
	@override String get settings => 'Ayarlar';
}

// Path: discover
class _StringsDiscoverAz implements _StringsDiscoverEn {
	_StringsDiscoverAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bu günün təhlükələri';
	@override String get swipeHint => 'Növbəti üçün sürüşdürün';
	@override String get tapHint => 'Ətraflı məlumat üçün toxunun';
}

// Path: search
class _StringsSearchAz implements _StringsSearchEn {
	_StringsSearchAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Heyvan axtar...';
	@override String get noResults => 'Heç bir heyvan tapılmadı';
	@override String get filterAll => 'Hamısı';
	@override String get filterInsects => 'Həşəratlar';
	@override String get filterReptiles => 'Sürünənlər';
	@override String get filterMammals => 'Məməlilər';
	@override String get filterCanines => 'İt cinsi';
	@override String get filterFelines => 'Pişik cinsi';
}

// Path: detail
class _StringsDetailAz implements _StringsDetailEn {
	_StringsDetailAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Qovan tezliklər';
	@override String get about => 'Bu heyvan haqqında';
	@override String get activeSeason => 'Aktiv mövsüm';
	@override String get playTone => 'Hz tonunu çal';
	@override String get stopTone => 'Dayandır';
	@override String get dangerLow => 'Aşağı təhlükə';
	@override String get dangerMedium => 'Orta təhlükə';
	@override String get dangerHigh => 'Yüksək təhlükə';
	@override String get funFact => 'Maraqlı fakt';
	@override String get flashDistract => 'Diqqəti dağıt';
	@override String get flashStop => 'İşığı dayandır';
	@override String get flashUnavailable => 'Bu cihazda fənər mövcud deyil';
	@override String get topCountries => 'Əsas Ölkələr';
	@override String get riskGroups => 'Risk Qrupları';
	@override String get riskChildren => 'Uşaqlar';
	@override String get riskElderly => 'Yaşlılar';
	@override String get riskAdults => 'Böyüklər';
	@override String get riskOutdoors => 'Açıq hava';
	@override String get mainContinents => 'Əsas Qitələr';
	@override String get dangerousAgeGroups => 'Həssas Yaş Qrupları';
}

// Path: map
class _StringsMapAz implements _StringsMapEn {
	_StringsMapAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yaşayış xəritəsi';
	@override String get viewDetails => 'Ətraflı bax';
	@override String get searchAnimal => 'Heyvan axtar';
	@override String get filterLabel => 'Kateqoriya';
	@override String get clusterLabel => 'heyvan';
}

// Path: settings
class _StringsSettingsAz implements _StringsSettingsEn {
	_StringsSettingsAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get language => 'Dil';
	@override String get languageSubtitle => 'Tətbiq dilini seçin';
	@override String get about => 'Haqqında';
	@override String get version => 'Versiya';
	@override String get appearanceSection => 'GÖRÜNÜŞ';
	@override String get darkMode => 'Qara rejim';
	@override String get darkModeSubtitle => 'Həmişə aktiv — açıq hava üçün optimallaşdırılıb';
	@override String get darkModeActive => 'Aktiv';
	@override String get audioSection => 'SɘS';
	@override String get tonePlacback => 'Ton oxutma';
	@override String get tonePlaybackSubtitle => 'Qovma tezliyə sahib xəlis sinus dalğası';
	@override String get loopMode => 'Dövr rejimi';
	@override String get loopModeSubtitle => 'Dayandırılana qədər fasilasız təkrar';
	@override String get languageSection => 'DİL';
	@override String get footer => 'Təbiət səvərləri üçün hazırlandı 🌿';
}

// Path: categories
class _StringsCategoriesAz implements _StringsCategoriesEn {
	_StringsCategoriesAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Həşərat';
	@override String get reptile => 'Sürünən';
	@override String get mammal => 'Məməli';
	@override String get canine => 'İt cinsi';
	@override String get feline => 'Pişik cinsi';
}

// Path: months
class _StringsMonthsAz implements _StringsMonthsEn {
	_StringsMonthsAz._(this._root);

	@override final _StringsAz _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Yan';
	@override String get feb => 'Fev';
	@override String get mar => 'Mar';
	@override String get apr => 'Apr';
	@override String get may => 'May';
	@override String get jun => 'İyn';
	@override String get jul => 'İyl';
	@override String get aug => 'Avq';
	@override String get sep => 'Sen';
	@override String get oct => 'Okt';
	@override String get nov => 'Noy';
	@override String get dec => 'Dek';
}

// Path: <root>
class _StringsDe implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsDe.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.de,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <de>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsDe _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppDe app = _StringsAppDe._(_root);
	@override late final _StringsNavDe nav = _StringsNavDe._(_root);
	@override late final _StringsDiscoverDe discover = _StringsDiscoverDe._(_root);
	@override late final _StringsSearchDe search = _StringsSearchDe._(_root);
	@override late final _StringsDetailDe detail = _StringsDetailDe._(_root);
	@override late final _StringsMapDe map = _StringsMapDe._(_root);
	@override late final _StringsSettingsDe settings = _StringsSettingsDe._(_root);
	@override late final _StringsCategoriesDe categories = _StringsCategoriesDe._(_root);
	@override late final _StringsMonthsDe months = _StringsMonthsDe._(_root);
}

// Path: app
class _StringsAppDe implements _StringsAppEn {
	_StringsAppDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Mit Hz schützen, in der Natur bleiben';
}

// Path: nav
class _StringsNavDe implements _StringsNavEn {
	_StringsNavDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Entdecken';
	@override String get search => 'Suchen';
	@override String get map => 'Karte';
	@override String get settings => 'Einstellungen';
}

// Path: discover
class _StringsDiscoverDe implements _StringsDiscoverEn {
	_StringsDiscoverDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Heutige Gefahren';
	@override String get swipeHint => 'Wischen für das Nächste';
	@override String get tapHint => 'Tippen für Details';
}

// Path: search
class _StringsSearchDe implements _StringsSearchEn {
	_StringsSearchDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Tiere suchen...';
	@override String get noResults => 'Keine Tiere gefunden';
	@override String get filterAll => 'Alle';
	@override String get filterInsects => 'Insekten';
	@override String get filterReptiles => 'Reptilien';
	@override String get filterMammals => 'Säugetiere';
	@override String get filterCanines => 'Hunde';
	@override String get filterFelines => 'Katzen';
}

// Path: detail
class _StringsDetailDe implements _StringsDetailEn {
	_StringsDetailDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Abwehrfrequenzen';
	@override String get about => 'Über dieses Tier';
	@override String get activeSeason => 'Aktive Saison';
	@override String get playTone => 'Hz-Ton abspielen';
	@override String get stopTone => 'Stopp';
	@override String get dangerLow => 'Geringe Gefahr';
	@override String get dangerMedium => 'Mittlere Gefahr';
	@override String get dangerHigh => 'Hohe Gefahr';
	@override String get funFact => 'Wissenswertes';
	@override String get flashDistract => 'Licht zur Ablenkung';
	@override String get flashStop => 'Licht stoppen';
	@override String get flashUnavailable => 'Taschenlampe auf diesem Gerät nicht verfügbar';
	@override String get topCountries => 'Top-Länder';
	@override String get riskGroups => 'Risiko nach Gruppe';
	@override String get riskChildren => 'Kinder';
	@override String get riskElderly => 'Senioren';
	@override String get riskAdults => 'Erwachsene';
	@override String get riskOutdoors => 'Im Freien';
	@override String get mainContinents => 'Hauptkontinente';
	@override String get dangerousAgeGroups => 'Gefährdete Altersgruppen';
}

// Path: map
class _StringsMapDe implements _StringsMapEn {
	_StringsMapDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Habitatkarte';
	@override String get viewDetails => 'Details anzeigen';
	@override String get searchAnimal => 'Tier suchen';
	@override String get filterLabel => 'Kategorie';
	@override String get clusterLabel => 'Tiere';
}

// Path: settings
class _StringsSettingsDe implements _StringsSettingsEn {
	_StringsSettingsDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get title => 'Einstellungen';
	@override String get language => 'Sprache';
	@override String get languageSubtitle => 'App-Sprache auswählen';
	@override String get about => 'Über';
	@override String get version => 'Version';
	@override String get appearanceSection => 'ERSCHEINUNGSBILD';
	@override String get darkMode => 'Dunkler Modus';
	@override String get darkModeSubtitle => 'Immer aktiv — für den Außenbereich optimiert';
	@override String get darkModeActive => 'Aktiv';
	@override String get audioSection => 'AUDIO';
	@override String get tonePlacback => 'Tonwiedergabe';
	@override String get tonePlaybackSubtitle => 'Reine Sinuswelle bei Primär-Abwehrfrequenz';
	@override String get loopMode => 'Schleifenmodus';
	@override String get loopModeSubtitle => 'Wird nahtlos wiederholt bis zum Stopp';
	@override String get languageSection => 'SPRACHE';
	@override String get footer => 'Für Naturliebhaber gemacht 🌿';
}

// Path: categories
class _StringsCategoriesDe implements _StringsCategoriesEn {
	_StringsCategoriesDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Insekt';
	@override String get reptile => 'Reptil';
	@override String get mammal => 'Säugetier';
	@override String get canine => 'Hund';
	@override String get feline => 'Katze';
}

// Path: months
class _StringsMonthsDe implements _StringsMonthsEn {
	_StringsMonthsDe._(this._root);

	@override final _StringsDe _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Jan';
	@override String get feb => 'Feb';
	@override String get mar => 'Mär';
	@override String get apr => 'Apr';
	@override String get may => 'Mai';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Aug';
	@override String get sep => 'Sep';
	@override String get oct => 'Okt';
	@override String get nov => 'Nov';
	@override String get dec => 'Dez';
}

// Path: <root>
class _StringsEs implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsEs.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.es,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <es>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsEs _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppEs app = _StringsAppEs._(_root);
	@override late final _StringsNavEs nav = _StringsNavEs._(_root);
	@override late final _StringsDiscoverEs discover = _StringsDiscoverEs._(_root);
	@override late final _StringsSearchEs search = _StringsSearchEs._(_root);
	@override late final _StringsDetailEs detail = _StringsDetailEs._(_root);
	@override late final _StringsMapEs map = _StringsMapEs._(_root);
	@override late final _StringsSettingsEs settings = _StringsSettingsEs._(_root);
	@override late final _StringsCategoriesEs categories = _StringsCategoriesEs._(_root);
	@override late final _StringsMonthsEs months = _StringsMonthsEs._(_root);
}

// Path: app
class _StringsAppEs implements _StringsAppEn {
	_StringsAppEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Proteja con Hz, quédese en la naturaleza';
}

// Path: nav
class _StringsNavEs implements _StringsNavEn {
	_StringsNavEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Descubrir';
	@override String get search => 'Buscar';
	@override String get map => 'Mapa';
	@override String get settings => 'Ajustes';
}

// Path: discover
class _StringsDiscoverEs implements _StringsDiscoverEn {
	_StringsDiscoverEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Amenazas de hoy';
	@override String get swipeHint => 'Desliza para el siguiente';
	@override String get tapHint => 'Toca para detalles';
}

// Path: search
class _StringsSearchEs implements _StringsSearchEn {
	_StringsSearchEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Buscar animales...';
	@override String get noResults => 'No se encontraron animales';
	@override String get filterAll => 'Todos';
	@override String get filterInsects => 'Insectos';
	@override String get filterReptiles => 'Reptiles';
	@override String get filterMammals => 'Mamíferos';
	@override String get filterCanines => 'Cánidos';
	@override String get filterFelines => 'Félidos';
}

// Path: detail
class _StringsDetailEs implements _StringsDetailEn {
	_StringsDetailEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Frecuencias repelentes';
	@override String get about => 'Sobre este animal';
	@override String get activeSeason => 'Temporada activa';
	@override String get playTone => 'Reproducir tono Hz';
	@override String get stopTone => 'Detener';
	@override String get dangerLow => 'Peligro bajo';
	@override String get dangerMedium => 'Peligro medio';
	@override String get dangerHigh => 'Peligro alto';
	@override String get funFact => 'Dato curioso';
	@override String get flashDistract => 'Flash para distraer';
	@override String get flashStop => 'Detener flash';
	@override String get flashUnavailable => 'Linterna no disponible en este dispositivo';
	@override String get topCountries => 'Países principales';
	@override String get riskGroups => 'Riesgo por grupo';
	@override String get riskChildren => 'Niños';
	@override String get riskElderly => 'Ancianos';
	@override String get riskAdults => 'Adultos';
	@override String get riskOutdoors => 'Al aire libre';
	@override String get mainContinents => 'Continentes principales';
	@override String get dangerousAgeGroups => 'Grupos de edad vulnerables';
}

// Path: map
class _StringsMapEs implements _StringsMapEn {
	_StringsMapEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapa de hábitats';
	@override String get viewDetails => 'Ver detalles';
	@override String get searchAnimal => 'Buscar animal';
	@override String get filterLabel => 'Categoría';
	@override String get clusterLabel => 'animales';
}

// Path: settings
class _StringsSettingsEs implements _StringsSettingsEn {
	_StringsSettingsEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ajustes';
	@override String get language => 'Idioma';
	@override String get languageSubtitle => 'Seleccionar idioma';
	@override String get about => 'Acerca de';
	@override String get version => 'Versión';
	@override String get appearanceSection => 'APARIENCIA';
	@override String get darkMode => 'Modo oscuro';
	@override String get darkModeSubtitle => 'Siempre activo — optimizado para uso al aire libre';
	@override String get darkModeActive => 'Activo';
	@override String get audioSection => 'AUDIO';
	@override String get tonePlacback => 'Reproducción de tono';
	@override String get tonePlaybackSubtitle => 'Onda sinusoidal pura en la frecuencia principal de repulsión';
	@override String get loopMode => 'Modo bucle';
	@override String get loopModeSubtitle => 'Se repite sin interrupciones hasta detenerse';
	@override String get languageSection => 'IDIOMA';
	@override String get footer => 'Hecho para los amantes de la naturaleza 🌿';
}

// Path: categories
class _StringsCategoriesEs implements _StringsCategoriesEn {
	_StringsCategoriesEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Insecto';
	@override String get reptile => 'Reptil';
	@override String get mammal => 'Mamífero';
	@override String get canine => 'Cánido';
	@override String get feline => 'Félido';
}

// Path: months
class _StringsMonthsEs implements _StringsMonthsEn {
	_StringsMonthsEs._(this._root);

	@override final _StringsEs _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Ene';
	@override String get feb => 'Feb';
	@override String get mar => 'Mar';
	@override String get apr => 'Abr';
	@override String get may => 'May';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Ago';
	@override String get sep => 'Sep';
	@override String get oct => 'Oct';
	@override String get nov => 'Nov';
	@override String get dec => 'Dic';
}

// Path: <root>
class _StringsFr implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsFr.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.fr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <fr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsFr _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppFr app = _StringsAppFr._(_root);
	@override late final _StringsNavFr nav = _StringsNavFr._(_root);
	@override late final _StringsDiscoverFr discover = _StringsDiscoverFr._(_root);
	@override late final _StringsSearchFr search = _StringsSearchFr._(_root);
	@override late final _StringsDetailFr detail = _StringsDetailFr._(_root);
	@override late final _StringsMapFr map = _StringsMapFr._(_root);
	@override late final _StringsSettingsFr settings = _StringsSettingsFr._(_root);
	@override late final _StringsCategoriesFr categories = _StringsCategoriesFr._(_root);
	@override late final _StringsMonthsFr months = _StringsMonthsFr._(_root);
}

// Path: app
class _StringsAppFr implements _StringsAppEn {
	_StringsAppFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Protégez par Hz, restez en nature';
}

// Path: nav
class _StringsNavFr implements _StringsNavEn {
	_StringsNavFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Découvrir';
	@override String get search => 'Rechercher';
	@override String get map => 'Carte';
	@override String get settings => 'Paramètres';
}

// Path: discover
class _StringsDiscoverFr implements _StringsDiscoverEn {
	_StringsDiscoverFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Menaces du jour';
	@override String get swipeHint => 'Glissez pour le suivant';
	@override String get tapHint => 'Appuyez pour les détails';
}

// Path: search
class _StringsSearchFr implements _StringsSearchEn {
	_StringsSearchFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Rechercher des animaux...';
	@override String get noResults => 'Aucun animal trouvé';
	@override String get filterAll => 'Tous';
	@override String get filterInsects => 'Insectes';
	@override String get filterReptiles => 'Reptiles';
	@override String get filterMammals => 'Mammifères';
	@override String get filterCanines => 'Canidés';
	@override String get filterFelines => 'Félidés';
}

// Path: detail
class _StringsDetailFr implements _StringsDetailEn {
	_StringsDetailFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Fréquences répulsives';
	@override String get about => 'À propos de cet animal';
	@override String get activeSeason => 'Saison active';
	@override String get playTone => 'Jouer la tonalité Hz';
	@override String get stopTone => 'Arrêter';
	@override String get dangerLow => 'Danger faible';
	@override String get dangerMedium => 'Danger moyen';
	@override String get dangerHigh => 'Danger élevé';
	@override String get funFact => 'Le saviez-vous ?';
	@override String get flashDistract => 'Flash pour distraire';
	@override String get flashStop => 'Arrêter le flash';
	@override String get flashUnavailable => 'Lampe de poche non disponible sur cet appareil';
	@override String get topCountries => 'Pays principaux';
	@override String get riskGroups => 'Risque par groupe';
	@override String get riskChildren => 'Enfants';
	@override String get riskElderly => 'Personnes âgées';
	@override String get riskAdults => 'Adultes';
	@override String get riskOutdoors => 'En plein air';
	@override String get mainContinents => 'Continents principaux';
	@override String get dangerousAgeGroups => 'Groupes d\'âge vulnérables';
}

// Path: map
class _StringsMapFr implements _StringsMapEn {
	_StringsMapFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Carte des habitats';
	@override String get viewDetails => 'Voir les détails';
	@override String get searchAnimal => 'Rechercher un animal';
	@override String get filterLabel => 'Catégorie';
	@override String get clusterLabel => 'animaux';
}

// Path: settings
class _StringsSettingsFr implements _StringsSettingsEn {
	_StringsSettingsFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Paramètres';
	@override String get language => 'Langue';
	@override String get languageSubtitle => 'Choisir la langue';
	@override String get about => 'À propos';
	@override String get version => 'Version';
	@override String get appearanceSection => 'APPARENCE';
	@override String get darkMode => 'Mode sombre';
	@override String get darkModeSubtitle => 'Toujours actif — optimisé pour une utilisation en extérieur';
	@override String get darkModeActive => 'Actif';
	@override String get audioSection => 'AUDIO';
	@override String get tonePlacback => 'Lecture du ton';
	@override String get tonePlaybackSubtitle => 'Onde sinusoïdale pure à la fréquence de répulsion principale';
	@override String get loopMode => 'Mode boucle';
	@override String get loopModeSubtitle => 'Se répète sans interruption jusqu\'à l\'arrêt';
	@override String get languageSection => 'LANGUE';
	@override String get footer => 'Fait pour les amoureux de la nature 🌿';
}

// Path: categories
class _StringsCategoriesFr implements _StringsCategoriesEn {
	_StringsCategoriesFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Insecte';
	@override String get reptile => 'Reptile';
	@override String get mammal => 'Mammifère';
	@override String get canine => 'Canidé';
	@override String get feline => 'Félidé';
}

// Path: months
class _StringsMonthsFr implements _StringsMonthsEn {
	_StringsMonthsFr._(this._root);

	@override final _StringsFr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Jan';
	@override String get feb => 'Fév';
	@override String get mar => 'Mar';
	@override String get apr => 'Avr';
	@override String get may => 'Mai';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Aoû';
	@override String get sep => 'Sep';
	@override String get oct => 'Oct';
	@override String get nov => 'Nov';
	@override String get dec => 'Déc';
}

// Path: <root>
class _StringsIt implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsIt.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.it,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <it>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsIt _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppIt app = _StringsAppIt._(_root);
	@override late final _StringsNavIt nav = _StringsNavIt._(_root);
	@override late final _StringsDiscoverIt discover = _StringsDiscoverIt._(_root);
	@override late final _StringsSearchIt search = _StringsSearchIt._(_root);
	@override late final _StringsDetailIt detail = _StringsDetailIt._(_root);
	@override late final _StringsMapIt map = _StringsMapIt._(_root);
	@override late final _StringsSettingsIt settings = _StringsSettingsIt._(_root);
	@override late final _StringsCategoriesIt categories = _StringsCategoriesIt._(_root);
	@override late final _StringsMonthsIt months = _StringsMonthsIt._(_root);
}

// Path: app
class _StringsAppIt implements _StringsAppEn {
	_StringsAppIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Proteggi con Hz, rimani in natura';
}

// Path: nav
class _StringsNavIt implements _StringsNavEn {
	_StringsNavIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Scopri';
	@override String get search => 'Cerca';
	@override String get map => 'Mappa';
	@override String get settings => 'Impostazioni';
}

// Path: discover
class _StringsDiscoverIt implements _StringsDiscoverEn {
	_StringsDiscoverIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Pericoli di oggi';
	@override String get swipeHint => 'Scorri per il prossimo';
	@override String get tapHint => 'Tocca per i dettagli';
}

// Path: search
class _StringsSearchIt implements _StringsSearchEn {
	_StringsSearchIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Cerca animali...';
	@override String get noResults => 'Nessun animale trovato';
	@override String get filterAll => 'Tutti';
	@override String get filterInsects => 'Insetti';
	@override String get filterReptiles => 'Rettili';
	@override String get filterMammals => 'Mammiferi';
	@override String get filterCanines => 'Canidi';
	@override String get filterFelines => 'Felidi';
}

// Path: detail
class _StringsDetailIt implements _StringsDetailEn {
	_StringsDetailIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Frequenze repellenti';
	@override String get about => 'Su questo animale';
	@override String get activeSeason => 'Stagione attiva';
	@override String get playTone => 'Riproduci tono Hz';
	@override String get stopTone => 'Ferma';
	@override String get dangerLow => 'Pericolo basso';
	@override String get dangerMedium => 'Pericolo medio';
	@override String get dangerHigh => 'Pericolo alto';
	@override String get funFact => 'Lo sapevi?';
	@override String get flashDistract => 'Flash per distrarre';
	@override String get flashStop => 'Ferma il flash';
	@override String get flashUnavailable => 'Torcia non disponibile su questo dispositivo';
	@override String get topCountries => 'Paesi principali';
	@override String get riskGroups => 'Rischio per gruppo';
	@override String get riskChildren => 'Bambini';
	@override String get riskElderly => 'Anziani';
	@override String get riskAdults => 'Adulti';
	@override String get riskOutdoors => 'All\'aperto';
	@override String get mainContinents => 'Continenti principali';
	@override String get dangerousAgeGroups => 'Gruppi di età vulnerabili';
}

// Path: map
class _StringsMapIt implements _StringsMapEn {
	_StringsMapIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mappa degli habitat';
	@override String get viewDetails => 'Vedi dettagli';
	@override String get searchAnimal => 'Cerca animale';
	@override String get filterLabel => 'Categoria';
	@override String get clusterLabel => 'animali';
}

// Path: settings
class _StringsSettingsIt implements _StringsSettingsEn {
	_StringsSettingsIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Impostazioni';
	@override String get language => 'Lingua';
	@override String get languageSubtitle => 'Seleziona la lingua';
	@override String get about => 'Info';
	@override String get version => 'Versione';
	@override String get appearanceSection => 'ASPETTO';
	@override String get darkMode => 'Modalità scura';
	@override String get darkModeSubtitle => 'Sempre attiva — ottimizzata per l\'uso all\'aperto';
	@override String get darkModeActive => 'Attiva';
	@override String get audioSection => 'AUDIO';
	@override String get tonePlacback => 'Riproduzione tono';
	@override String get tonePlaybackSubtitle => 'Onda sinusoidale pura alla frequenza repellente principale';
	@override String get loopMode => 'Modalità loop';
	@override String get loopModeSubtitle => 'Ripete senza interruzioni fino all\'arresto';
	@override String get languageSection => 'LINGUA';
	@override String get footer => 'Fatto per gli amanti della natura 🌿';
}

// Path: categories
class _StringsCategoriesIt implements _StringsCategoriesEn {
	_StringsCategoriesIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Insetto';
	@override String get reptile => 'Rettile';
	@override String get mammal => 'Mammifero';
	@override String get canine => 'Canide';
	@override String get feline => 'Felide';
}

// Path: months
class _StringsMonthsIt implements _StringsMonthsEn {
	_StringsMonthsIt._(this._root);

	@override final _StringsIt _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Gen';
	@override String get feb => 'Feb';
	@override String get mar => 'Mar';
	@override String get apr => 'Apr';
	@override String get may => 'Mag';
	@override String get jun => 'Giu';
	@override String get jul => 'Lug';
	@override String get aug => 'Ago';
	@override String get sep => 'Set';
	@override String get oct => 'Ott';
	@override String get nov => 'Nov';
	@override String get dec => 'Dic';
}

// Path: <root>
class _StringsPt implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsPt.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.pt,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <pt>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsPt _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppPt app = _StringsAppPt._(_root);
	@override late final _StringsNavPt nav = _StringsNavPt._(_root);
	@override late final _StringsDiscoverPt discover = _StringsDiscoverPt._(_root);
	@override late final _StringsSearchPt search = _StringsSearchPt._(_root);
	@override late final _StringsDetailPt detail = _StringsDetailPt._(_root);
	@override late final _StringsMapPt map = _StringsMapPt._(_root);
	@override late final _StringsSettingsPt settings = _StringsSettingsPt._(_root);
	@override late final _StringsCategoriesPt categories = _StringsCategoriesPt._(_root);
	@override late final _StringsMonthsPt months = _StringsMonthsPt._(_root);
}

// Path: app
class _StringsAppPt implements _StringsAppEn {
	_StringsAppPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Proteja com Hz, fique na natureza';
}

// Path: nav
class _StringsNavPt implements _StringsNavEn {
	_StringsNavPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Descobrir';
	@override String get search => 'Pesquisar';
	@override String get map => 'Mapa';
	@override String get settings => 'Configurações';
}

// Path: discover
class _StringsDiscoverPt implements _StringsDiscoverEn {
	_StringsDiscoverPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Perigos de hoje';
	@override String get swipeHint => 'Deslize para o próximo';
	@override String get tapHint => 'Toque para detalhes';
}

// Path: search
class _StringsSearchPt implements _StringsSearchEn {
	_StringsSearchPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Pesquisar animais...';
	@override String get noResults => 'Nenhum animal encontrado';
	@override String get filterAll => 'Todos';
	@override String get filterInsects => 'Insetos';
	@override String get filterReptiles => 'Répteis';
	@override String get filterMammals => 'Mamíferos';
	@override String get filterCanines => 'Canídeos';
	@override String get filterFelines => 'Felídeos';
}

// Path: detail
class _StringsDetailPt implements _StringsDetailEn {
	_StringsDetailPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Frequências repelentes';
	@override String get about => 'Sobre este animal';
	@override String get activeSeason => 'Temporada ativa';
	@override String get playTone => 'Reproduzir tom Hz';
	@override String get stopTone => 'Parar';
	@override String get dangerLow => 'Perigo baixo';
	@override String get dangerMedium => 'Perigo médio';
	@override String get dangerHigh => 'Perigo alto';
	@override String get funFact => 'Curiosidade';
	@override String get flashDistract => 'Flash para distrair';
	@override String get flashStop => 'Parar flash';
	@override String get flashUnavailable => 'Lanterna não disponível neste dispositivo';
	@override String get topCountries => 'Principais países';
	@override String get riskGroups => 'Risco por grupo';
	@override String get riskChildren => 'Crianças';
	@override String get riskElderly => 'Idosos';
	@override String get riskAdults => 'Adultos';
	@override String get riskOutdoors => 'Ao ar livre';
	@override String get mainContinents => 'Principais continentes';
	@override String get dangerousAgeGroups => 'Faixas etárias vulneráveis';
}

// Path: map
class _StringsMapPt implements _StringsMapEn {
	_StringsMapPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Mapa de habitats';
	@override String get viewDetails => 'Ver detalhes';
	@override String get searchAnimal => 'Pesquisar animal';
	@override String get filterLabel => 'Categoria';
	@override String get clusterLabel => 'animais';
}

// Path: settings
class _StringsSettingsPt implements _StringsSettingsEn {
	_StringsSettingsPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get title => 'Configurações';
	@override String get language => 'Idioma';
	@override String get languageSubtitle => 'Selecionar idioma';
	@override String get about => 'Sobre';
	@override String get version => 'Versão';
	@override String get appearanceSection => 'APARÊNCIA';
	@override String get darkMode => 'Modo escuro';
	@override String get darkModeSubtitle => 'Sempre ativo — otimizado para uso ao ar livre';
	@override String get darkModeActive => 'Ativo';
	@override String get audioSection => 'AUDIO';
	@override String get tonePlacback => 'Reprodução de tom';
	@override String get tonePlaybackSubtitle => 'Onda senoidal pura na frequência de repulsão principal';
	@override String get loopMode => 'Modo repetição';
	@override String get loopModeSubtitle => 'Repete continuamente até ser parado';
	@override String get languageSection => 'IDIOMA';
	@override String get footer => 'Feito para amantes da natureza 🌿';
}

// Path: categories
class _StringsCategoriesPt implements _StringsCategoriesEn {
	_StringsCategoriesPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Inseto';
	@override String get reptile => 'Réptil';
	@override String get mammal => 'Mamífero';
	@override String get canine => 'Canídeo';
	@override String get feline => 'Felídeo';
}

// Path: months
class _StringsMonthsPt implements _StringsMonthsEn {
	_StringsMonthsPt._(this._root);

	@override final _StringsPt _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Jan';
	@override String get feb => 'Fev';
	@override String get mar => 'Mar';
	@override String get apr => 'Abr';
	@override String get may => 'Mai';
	@override String get jun => 'Jun';
	@override String get jul => 'Jul';
	@override String get aug => 'Ago';
	@override String get sep => 'Set';
	@override String get oct => 'Out';
	@override String get nov => 'Nov';
	@override String get dec => 'Dez';
}

// Path: <root>
class _StringsRu implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsRu.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.ru,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <ru>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsRu _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppRu app = _StringsAppRu._(_root);
	@override late final _StringsNavRu nav = _StringsNavRu._(_root);
	@override late final _StringsDiscoverRu discover = _StringsDiscoverRu._(_root);
	@override late final _StringsSearchRu search = _StringsSearchRu._(_root);
	@override late final _StringsDetailRu detail = _StringsDetailRu._(_root);
	@override late final _StringsMapRu map = _StringsMapRu._(_root);
	@override late final _StringsSettingsRu settings = _StringsSettingsRu._(_root);
	@override late final _StringsCategoriesRu categories = _StringsCategoriesRu._(_root);
	@override late final _StringsMonthsRu months = _StringsMonthsRu._(_root);
}

// Path: app
class _StringsAppRu implements _StringsAppEn {
	_StringsAppRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Защита Hz, жизнь на природе';
}

// Path: nav
class _StringsNavRu implements _StringsNavEn {
	_StringsNavRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Обзор';
	@override String get search => 'Поиск';
	@override String get map => 'Карта';
	@override String get settings => 'Настройки';
}

// Path: discover
class _StringsDiscoverRu implements _StringsDiscoverEn {
	_StringsDiscoverRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Угрозы сегодня';
	@override String get swipeHint => 'Листайте для следующего';
	@override String get tapHint => 'Нажмите для деталей';
}

// Path: search
class _StringsSearchRu implements _StringsSearchEn {
	_StringsSearchRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Поиск животных...';
	@override String get noResults => 'Животные не найдены';
	@override String get filterAll => 'Все';
	@override String get filterInsects => 'Насекомые';
	@override String get filterReptiles => 'Рептилии';
	@override String get filterMammals => 'Млекопитающие';
	@override String get filterCanines => 'Собачьи';
	@override String get filterFelines => 'Кошачьи';
}

// Path: detail
class _StringsDetailRu implements _StringsDetailEn {
	_StringsDetailRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Отпугивающие частоты';
	@override String get about => 'Об этом животном';
	@override String get activeSeason => 'Активный сезон';
	@override String get playTone => 'Воспроизвести тон Hz';
	@override String get stopTone => 'Остановить';
	@override String get dangerLow => 'Низкая опасность';
	@override String get dangerMedium => 'Средняя опасность';
	@override String get dangerHigh => 'Высокая опасность';
	@override String get funFact => 'Интересный факт';
	@override String get flashDistract => 'Вспышка для отвлечения';
	@override String get flashStop => 'Остановить вспышку';
	@override String get flashUnavailable => 'Фонарик недоступен на этом устройстве';
	@override String get topCountries => 'Основные страны';
	@override String get riskGroups => 'Риск по группам';
	@override String get riskChildren => 'Дети';
	@override String get riskElderly => 'Пожилые';
	@override String get riskAdults => 'Взрослые';
	@override String get riskOutdoors => 'На открытом воздухе';
	@override String get mainContinents => 'Основные континенты';
	@override String get dangerousAgeGroups => 'Уязвимые возрастные группы';
}

// Path: map
class _StringsMapRu implements _StringsMapEn {
	_StringsMapRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Карта обитания';
	@override String get viewDetails => 'Подробнее';
	@override String get searchAnimal => 'Поиск животного';
	@override String get filterLabel => 'Категория';
	@override String get clusterLabel => 'животных';
}

// Path: settings
class _StringsSettingsRu implements _StringsSettingsEn {
	_StringsSettingsRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get title => 'Настройки';
	@override String get language => 'Язык';
	@override String get languageSubtitle => 'Выберите язык приложения';
	@override String get about => 'О приложении';
	@override String get version => 'Версия';
	@override String get appearanceSection => 'ВНЕШНИЙ ВИД';
	@override String get darkMode => 'Тёмный режим';
	@override String get darkModeSubtitle => 'Всегда включён — оптимизирован для использования на открытом воздухе';
	@override String get darkModeActive => 'Активно';
	@override String get audioSection => 'АУДИО';
	@override String get tonePlacback => 'Воспроизведение тона';
	@override String get tonePlaybackSubtitle => 'Чистая синусоида на основной частоте отпугивания';
	@override String get loopMode => 'Режим повтора';
	@override String get loopModeSubtitle => 'Непрерывно повторяется до остановки';
	@override String get languageSection => 'ЯЗЫК';
	@override String get footer => 'Создано для любителей природы 🌿';
}

// Path: categories
class _StringsCategoriesRu implements _StringsCategoriesEn {
	_StringsCategoriesRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Насекомое';
	@override String get reptile => 'Рептилия';
	@override String get mammal => 'Млекопитающее';
	@override String get canine => 'Собака';
	@override String get feline => 'Кошка';
}

// Path: months
class _StringsMonthsRu implements _StringsMonthsEn {
	_StringsMonthsRu._(this._root);

	@override final _StringsRu _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Янв';
	@override String get feb => 'Фев';
	@override String get mar => 'Мар';
	@override String get apr => 'Апр';
	@override String get may => 'Май';
	@override String get jun => 'Июн';
	@override String get jul => 'Июл';
	@override String get aug => 'Авг';
	@override String get sep => 'Сен';
	@override String get oct => 'Окт';
	@override String get nov => 'Ноя';
	@override String get dec => 'Дек';
}

// Path: <root>
class _StringsTr implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsTr.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.tr,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <tr>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsTr _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppTr app = _StringsAppTr._(_root);
	@override late final _StringsNavTr nav = _StringsNavTr._(_root);
	@override late final _StringsDiscoverTr discover = _StringsDiscoverTr._(_root);
	@override late final _StringsSearchTr search = _StringsSearchTr._(_root);
	@override late final _StringsDetailTr detail = _StringsDetailTr._(_root);
	@override late final _StringsMapTr map = _StringsMapTr._(_root);
	@override late final _StringsSettingsTr settings = _StringsSettingsTr._(_root);
	@override late final _StringsCategoriesTr categories = _StringsCategoriesTr._(_root);
	@override late final _StringsMonthsTr months = _StringsMonthsTr._(_root);
}

// Path: app
class _StringsAppTr implements _StringsAppEn {
	_StringsAppTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => 'Hz ile koru, doğada kal';
}

// Path: nav
class _StringsNavTr implements _StringsNavEn {
	_StringsNavTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get discover => 'Keşfet';
	@override String get search => 'Ara';
	@override String get map => 'Harita';
	@override String get settings => 'Ayarlar';
}

// Path: discover
class _StringsDiscoverTr implements _StringsDiscoverEn {
	_StringsDiscoverTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Bugünün tehlikeleri';
	@override String get swipeHint => 'Sonraki için kaydırın';
	@override String get tapHint => 'Detaylar için dokunun';
}

// Path: search
class _StringsSearchTr implements _StringsSearchEn {
	_StringsSearchTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get placeholder => 'Hayvan ara...';
	@override String get noResults => 'Hayvan bulunamadı';
	@override String get filterAll => 'Tümü';
	@override String get filterInsects => 'Böcekler';
	@override String get filterReptiles => 'Sürüngenler';
	@override String get filterMammals => 'Memeliler';
	@override String get filterCanines => 'Köpekler';
	@override String get filterFelines => 'Kediler';
}

// Path: detail
class _StringsDetailTr implements _StringsDetailEn {
	_StringsDetailTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get frequencies => 'Uzaklaştırma Frekansları';
	@override String get about => 'Bu hayvan hakkında';
	@override String get activeSeason => 'Aktif Mevsim';
	@override String get playTone => 'Hz Tonu Çal';
	@override String get stopTone => 'Durdur';
	@override String get dangerLow => 'Düşük Tehlike';
	@override String get dangerMedium => 'Orta Tehlike';
	@override String get dangerHigh => 'Yüksek Tehlike';
	@override String get funFact => 'İlginç Bilgi';
	@override String get flashDistract => 'Dikkat Dağıtmak İçin Işık';
	@override String get flashStop => 'Işığı Durdur';
	@override String get flashUnavailable => 'Bu cihazda fener mevcut değil';
	@override String get topCountries => 'En Çok Bulunduğu Ülkeler';
	@override String get riskGroups => 'Gruplara Göre Risk';
	@override String get riskChildren => 'Çocuklar';
	@override String get riskElderly => 'Yaşlılar';
	@override String get riskAdults => 'Yetişkinler';
	@override String get riskOutdoors => 'Açık Havada Olanlar';
	@override String get mainContinents => 'Ana Kıtalar';
	@override String get dangerousAgeGroups => 'Risk Altındaki Yaş Grupları';
}

// Path: map
class _StringsMapTr implements _StringsMapEn {
	_StringsMapTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Yaşam Alanı Haritası';
	@override String get viewDetails => 'Detayları Gör';
	@override String get searchAnimal => 'Hayvan ara';
	@override String get filterLabel => 'Kategori';
	@override String get clusterLabel => 'hayvan';
}

// Path: settings
class _StringsSettingsTr implements _StringsSettingsEn {
	_StringsSettingsTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get title => 'Ayarlar';
	@override String get language => 'Dil';
	@override String get languageSubtitle => 'Uygulama dilini seçin';
	@override String get about => 'Hakkında';
	@override String get version => 'Sürüm';
	@override String get appearanceSection => 'GÖRÜNÜM';
	@override String get darkMode => 'Karanlık Mod';
	@override String get darkModeSubtitle => 'Her zaman açık — açık hava kullanımı için optimize edildi';
	@override String get darkModeActive => 'Aktif';
	@override String get audioSection => 'SES';
	@override String get tonePlacback => 'Ton oynatma';
	@override String get tonePlaybackSubtitle => 'Birincil uzaklaştırma frekansında saf sinüs dalgası';
	@override String get loopMode => 'Döngü modu';
	@override String get loopModeSubtitle => 'Durdurulana kadar kesintisiz tekrar';
	@override String get languageSection => 'DİL';
	@override String get footer => 'Doğa severler için yapıldı 🌿';
}

// Path: categories
class _StringsCategoriesTr implements _StringsCategoriesEn {
	_StringsCategoriesTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get insect => 'Böcek';
	@override String get reptile => 'Sürüngen';
	@override String get mammal => 'Memeli';
	@override String get canine => 'Köpek';
	@override String get feline => 'Kedi';
}

// Path: months
class _StringsMonthsTr implements _StringsMonthsEn {
	_StringsMonthsTr._(this._root);

	@override final _StringsTr _root; // ignore: unused_field

	// Translations
	@override String get jan => 'Oca';
	@override String get feb => 'Şub';
	@override String get mar => 'Mar';
	@override String get apr => 'Nis';
	@override String get may => 'May';
	@override String get jun => 'Haz';
	@override String get jul => 'Tem';
	@override String get aug => 'Ağu';
	@override String get sep => 'Eyl';
	@override String get oct => 'Eki';
	@override String get nov => 'Kas';
	@override String get dec => 'Ara';
}

// Path: <root>
class _StringsZh implements Translations {
	/// You can call this constructor and build your own translation instance of this locale.
	/// Constructing via the enum [AppLocale.build] is preferred.
	_StringsZh.build({Map<String, Node>? overrides, PluralResolver? cardinalResolver, PluralResolver? ordinalResolver})
		: assert(overrides == null, 'Set "translation_overrides: true" in order to enable this feature.'),
		  $meta = TranslationMetadata(
		    locale: AppLocale.zh,
		    overrides: overrides ?? {},
		    cardinalResolver: cardinalResolver,
		    ordinalResolver: ordinalResolver,
		  ) {
		$meta.setFlatMapFunction(_flatMapFunction);
	}

	/// Metadata for the translations of <zh>.
	@override final TranslationMetadata<AppLocale, Translations> $meta;

	/// Access flat map
	@override dynamic operator[](String key) => $meta.getTranslation(key);

	@override late final _StringsZh _root = this; // ignore: unused_field

	// Translations
	@override late final _StringsAppZh app = _StringsAppZh._(_root);
	@override late final _StringsNavZh nav = _StringsNavZh._(_root);
	@override late final _StringsDiscoverZh discover = _StringsDiscoverZh._(_root);
	@override late final _StringsSearchZh search = _StringsSearchZh._(_root);
	@override late final _StringsDetailZh detail = _StringsDetailZh._(_root);
	@override late final _StringsMapZh map = _StringsMapZh._(_root);
	@override late final _StringsSettingsZh settings = _StringsSettingsZh._(_root);
	@override late final _StringsCategoriesZh categories = _StringsCategoriesZh._(_root);
	@override late final _StringsMonthsZh months = _StringsMonthsZh._(_root);
}

// Path: app
class _StringsAppZh implements _StringsAppEn {
	_StringsAppZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get name => 'Repello';
	@override String get tagline => '赫兹频率守护，亲近大自然';
}

// Path: nav
class _StringsNavZh implements _StringsNavEn {
	_StringsNavZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get discover => '发现';
	@override String get search => '搜索';
	@override String get map => '地图';
	@override String get settings => '设置';
}

// Path: discover
class _StringsDiscoverZh implements _StringsDiscoverEn {
	_StringsDiscoverZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '今日威胁';
	@override String get swipeHint => '滑动查看下一个';
	@override String get tapHint => '点击查看详情';
}

// Path: search
class _StringsSearchZh implements _StringsSearchEn {
	_StringsSearchZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get placeholder => '搜索动物...';
	@override String get noResults => '未找到动物';
	@override String get filterAll => '全部';
	@override String get filterInsects => '昆虫';
	@override String get filterReptiles => '爬行动物';
	@override String get filterMammals => '哺乳动物';
	@override String get filterCanines => '犬类';
	@override String get filterFelines => '猫类';
}

// Path: detail
class _StringsDetailZh implements _StringsDetailEn {
	_StringsDetailZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get frequencies => '驱赶频率';
	@override String get about => '关于此动物';
	@override String get activeSeason => '活跃季节';
	@override String get playTone => '播放Hz音调';
	@override String get stopTone => '停止';
	@override String get dangerLow => '低危险';
	@override String get dangerMedium => '中危险';
	@override String get dangerHigh => '高危险';
	@override String get funFact => '趣味知识';
	@override String get flashDistract => '闪光分散注意力';
	@override String get flashStop => '停止闪光';
	@override String get flashUnavailable => '此设备不支持手电筒';
	@override String get topCountries => '主要分布国家';
	@override String get riskGroups => '按人群划分的风险';
	@override String get riskChildren => '儿童';
	@override String get riskElderly => '老年人';
	@override String get riskAdults => '成年人';
	@override String get riskOutdoors => '户外活动者';
	@override String get mainContinents => '主要分布大洲';
	@override String get dangerousAgeGroups => '易受害年龄段';
}

// Path: map
class _StringsMapZh implements _StringsMapEn {
	_StringsMapZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '栖息地地图';
	@override String get viewDetails => '查看详情';
	@override String get searchAnimal => '搜索动物';
	@override String get filterLabel => '类别';
	@override String get clusterLabel => '动物';
}

// Path: settings
class _StringsSettingsZh implements _StringsSettingsEn {
	_StringsSettingsZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get title => '设置';
	@override String get language => '语言';
	@override String get languageSubtitle => '选择应用语言';
	@override String get about => '关于';
	@override String get version => '版本';
	@override String get appearanceSection => '外观';
	@override String get darkMode => '深色模式';
	@override String get darkModeSubtitle => '始终开启 — 专为户外使用优化';
	@override String get darkModeActive => '已开启';
	@override String get audioSection => '音频';
	@override String get tonePlacback => '音调播放';
	@override String get tonePlaybackSubtitle => '主驱递频率的纯正弦波';
	@override String get loopMode => '循环模式';
	@override String get loopModeSubtitle => '停止前无缝循环播放';
	@override String get languageSection => '语言';
	@override String get footer => '为大自然爱好者打造 🌿';
}

// Path: categories
class _StringsCategoriesZh implements _StringsCategoriesEn {
	_StringsCategoriesZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get insect => '昆虫';
	@override String get reptile => '爬行动物';
	@override String get mammal => '哺乳动物';
	@override String get canine => '犬类';
	@override String get feline => '猫类';
}

// Path: months
class _StringsMonthsZh implements _StringsMonthsEn {
	_StringsMonthsZh._(this._root);

	@override final _StringsZh _root; // ignore: unused_field

	// Translations
	@override String get jan => '1月';
	@override String get feb => '2月';
	@override String get mar => '3月';
	@override String get apr => '4月';
	@override String get may => '5月';
	@override String get jun => '6月';
	@override String get jul => '7月';
	@override String get aug => '8月';
	@override String get sep => '9月';
	@override String get oct => '10月';
	@override String get nov => '11月';
	@override String get dec => '12月';
}

/// Flat map(s) containing all translations.
/// Only for edge cases! For simple maps, use the map function of this library.

extension on Translations {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Protect with Hz, stay in nature';
			case 'nav.discover': return 'Discover';
			case 'nav.search': return 'Search';
			case 'nav.map': return 'Map';
			case 'nav.settings': return 'Settings';
			case 'discover.title': return 'Today\'s hazards';
			case 'discover.swipeHint': return 'Swipe for next';
			case 'discover.tapHint': return 'Tap for details';
			case 'search.placeholder': return 'Search animals...';
			case 'search.noResults': return 'No animals found';
			case 'search.filterAll': return 'All';
			case 'search.filterInsects': return 'Insects';
			case 'search.filterReptiles': return 'Reptiles';
			case 'search.filterMammals': return 'Mammals';
			case 'search.filterCanines': return 'Canines';
			case 'search.filterFelines': return 'Felines';
			case 'detail.frequencies': return 'Repelling Frequencies';
			case 'detail.about': return 'About this animal';
			case 'detail.activeSeason': return 'Active Season';
			case 'detail.playTone': return 'Play Hz Tone';
			case 'detail.stopTone': return 'Stop';
			case 'detail.dangerLow': return 'Low Danger';
			case 'detail.dangerMedium': return 'Medium Danger';
			case 'detail.dangerHigh': return 'High Danger';
			case 'detail.funFact': return 'Fun Fact';
			case 'detail.flashDistract': return 'Flash to Distract';
			case 'detail.flashStop': return 'Stop Flash';
			case 'detail.flashUnavailable': return 'Torch not available on this device';
			case 'detail.topCountries': return 'Top Countries';
			case 'detail.riskGroups': return 'Risk by Group';
			case 'detail.riskChildren': return 'Children';
			case 'detail.riskElderly': return 'Elderly';
			case 'detail.riskAdults': return 'Adults';
			case 'detail.riskOutdoors': return 'Outdoors';
			case 'detail.mainContinents': return 'Main Continents';
			case 'detail.dangerousAgeGroups': return 'Vulnerable Age Groups';
			case 'map.title': return 'Habitat Map';
			case 'map.viewDetails': return 'View Details';
			case 'map.searchAnimal': return 'Search animal';
			case 'map.filterLabel': return 'Category';
			case 'map.clusterLabel': return 'animals';
			case 'settings.title': return 'Settings';
			case 'settings.language': return 'Language';
			case 'settings.languageSubtitle': return 'Select app language';
			case 'settings.about': return 'About';
			case 'settings.version': return 'Version';
			case 'settings.appearanceSection': return 'APPEARANCE';
			case 'settings.darkMode': return 'Dark Mode';
			case 'settings.darkModeSubtitle': return 'Always on — optimised for outdoor use';
			case 'settings.darkModeActive': return 'Active';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Tone playback';
			case 'settings.tonePlaybackSubtitle': return 'Pure sine wave at primary repel frequency';
			case 'settings.loopMode': return 'Loop mode';
			case 'settings.loopModeSubtitle': return 'Seamlessly loops until stopped';
			case 'settings.languageSection': return 'LANGUAGE';
			case 'settings.footer': return 'Built for nature lovers 🌿';
			case 'categories.insect': return 'Insect';
			case 'categories.reptile': return 'Reptile';
			case 'categories.mammal': return 'Mammal';
			case 'categories.canine': return 'Canine';
			case 'categories.feline': return 'Feline';
			case 'months.jan': return 'Jan';
			case 'months.feb': return 'Feb';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Apr';
			case 'months.may': return 'May';
			case 'months.jun': return 'Jun';
			case 'months.jul': return 'Jul';
			case 'months.aug': return 'Aug';
			case 'months.sep': return 'Sep';
			case 'months.oct': return 'Oct';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Dec';
			default: return null;
		}
	}
}

extension on _StringsAr {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'ريبيلو';
			case 'app.tagline': return 'احمِ بالهرتز، ابقَ في الطبيعة';
			case 'nav.discover': return 'اكتشف';
			case 'nav.search': return 'بحث';
			case 'nav.map': return 'خريطة';
			case 'nav.settings': return 'الإعدادات';
			case 'discover.title': return 'مخاطر اليوم';
			case 'discover.swipeHint': return 'اسحب للتالي';
			case 'discover.tapHint': return 'انقر للتفاصيل';
			case 'search.placeholder': return 'ابحث عن حيوان...';
			case 'search.noResults': return 'لم يتم العثور على حيوانات';
			case 'search.filterAll': return 'الكل';
			case 'search.filterInsects': return 'الحشرات';
			case 'search.filterReptiles': return 'الزواحف';
			case 'search.filterMammals': return 'الثدييات';
			case 'search.filterCanines': return 'الكلاب';
			case 'search.filterFelines': return 'القطط';
			case 'detail.frequencies': return 'ترددات الطرد';
			case 'detail.about': return 'عن هذا الحيوان';
			case 'detail.activeSeason': return 'الموسم النشط';
			case 'detail.playTone': return 'تشغيل نبرة هرتز';
			case 'detail.stopTone': return 'إيقاف';
			case 'detail.dangerLow': return 'خطر منخفض';
			case 'detail.dangerMedium': return 'خطر متوسط';
			case 'detail.dangerHigh': return 'خطر مرتفع';
			case 'detail.funFact': return 'حقيقة ممتعة';
			case 'detail.flashDistract': return 'وميض لتشتيت الانتباه';
			case 'detail.flashStop': return 'إيقاف الوميض';
			case 'detail.flashUnavailable': return 'المصباح غير متاح على هذا الجهاز';
			case 'detail.topCountries': return 'أكثر الدول انتشاراً';
			case 'detail.riskGroups': return 'المخاطر حسب الفئة';
			case 'detail.riskChildren': return 'الأطفال';
			case 'detail.riskElderly': return 'كبار السن';
			case 'detail.riskAdults': return 'البالغون';
			case 'detail.riskOutdoors': return 'في الهواء الطلق';
			case 'detail.mainContinents': return 'القارات الرئيسية';
			case 'detail.dangerousAgeGroups': return 'الفئات العمرية الضعيفة';
			case 'map.title': return 'خريطة الموئل';
			case 'map.viewDetails': return 'عرض التفاصيل';
			case 'map.searchAnimal': return 'ابحث عن حيوان';
			case 'map.filterLabel': return 'الفئة';
			case 'map.clusterLabel': return 'حيوانات';
			case 'settings.title': return 'الإعدادات';
			case 'settings.language': return 'اللغة';
			case 'settings.languageSubtitle': return 'اختر لغة التطبيق';
			case 'settings.about': return 'حول';
			case 'settings.version': return 'الإصدار';
			case 'settings.appearanceSection': return 'المظهر';
			case 'settings.darkMode': return 'الوضع الداكن';
			case 'settings.darkModeSubtitle': return 'دائماً مفعّل — محسّن للاستخدام في الهواء الطلق';
			case 'settings.darkModeActive': return 'نشط';
			case 'settings.audioSection': return 'الصوت';
			case 'settings.tonePlacback': return 'تشغيل النغمة';
			case 'settings.tonePlaybackSubtitle': return 'موجة جيبية نقية عند تردد الطرد الرئيسي';
			case 'settings.loopMode': return 'وضع التكرار';
			case 'settings.loopModeSubtitle': return 'يتكرّر بسلاسة حتى يتوقف';
			case 'settings.languageSection': return 'اللغة';
			case 'settings.footer': return 'صُنع لعشاق الطبيعة 🌿';
			case 'categories.insect': return 'حشرة';
			case 'categories.reptile': return 'زاحف';
			case 'categories.mammal': return 'ثديي';
			case 'categories.canine': return 'كلب';
			case 'categories.feline': return 'قط';
			case 'months.jan': return 'يناير';
			case 'months.feb': return 'فبراير';
			case 'months.mar': return 'مارس';
			case 'months.apr': return 'أبريل';
			case 'months.may': return 'مايو';
			case 'months.jun': return 'يونيو';
			case 'months.jul': return 'يوليو';
			case 'months.aug': return 'أغسطس';
			case 'months.sep': return 'سبتمبر';
			case 'months.oct': return 'أكتوبر';
			case 'months.nov': return 'نوفمبر';
			case 'months.dec': return 'ديسمبر';
			default: return null;
		}
	}
}

extension on _StringsAz {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Tezliklə qoruyun, təbiətdə qalın';
			case 'nav.discover': return 'Kəşfet';
			case 'nav.search': return 'Axtar';
			case 'nav.map': return 'Xəritə';
			case 'nav.settings': return 'Ayarlar';
			case 'discover.title': return 'Bu günün təhlükələri';
			case 'discover.swipeHint': return 'Növbəti üçün sürüşdürün';
			case 'discover.tapHint': return 'Ətraflı məlumat üçün toxunun';
			case 'search.placeholder': return 'Heyvan axtar...';
			case 'search.noResults': return 'Heç bir heyvan tapılmadı';
			case 'search.filterAll': return 'Hamısı';
			case 'search.filterInsects': return 'Həşəratlar';
			case 'search.filterReptiles': return 'Sürünənlər';
			case 'search.filterMammals': return 'Məməlilər';
			case 'search.filterCanines': return 'İt cinsi';
			case 'search.filterFelines': return 'Pişik cinsi';
			case 'detail.frequencies': return 'Qovan tezliklər';
			case 'detail.about': return 'Bu heyvan haqqında';
			case 'detail.activeSeason': return 'Aktiv mövsüm';
			case 'detail.playTone': return 'Hz tonunu çal';
			case 'detail.stopTone': return 'Dayandır';
			case 'detail.dangerLow': return 'Aşağı təhlükə';
			case 'detail.dangerMedium': return 'Orta təhlükə';
			case 'detail.dangerHigh': return 'Yüksək təhlükə';
			case 'detail.funFact': return 'Maraqlı fakt';
			case 'detail.flashDistract': return 'Diqqəti dağıt';
			case 'detail.flashStop': return 'İşığı dayandır';
			case 'detail.flashUnavailable': return 'Bu cihazda fənər mövcud deyil';
			case 'detail.topCountries': return 'Əsas Ölkələr';
			case 'detail.riskGroups': return 'Risk Qrupları';
			case 'detail.riskChildren': return 'Uşaqlar';
			case 'detail.riskElderly': return 'Yaşlılar';
			case 'detail.riskAdults': return 'Böyüklər';
			case 'detail.riskOutdoors': return 'Açıq hava';
			case 'detail.mainContinents': return 'Əsas Qitələr';
			case 'detail.dangerousAgeGroups': return 'Həssas Yaş Qrupları';
			case 'map.title': return 'Yaşayış xəritəsi';
			case 'map.viewDetails': return 'Ətraflı bax';
			case 'map.searchAnimal': return 'Heyvan axtar';
			case 'map.filterLabel': return 'Kateqoriya';
			case 'map.clusterLabel': return 'heyvan';
			case 'settings.title': return 'Ayarlar';
			case 'settings.language': return 'Dil';
			case 'settings.languageSubtitle': return 'Tətbiq dilini seçin';
			case 'settings.about': return 'Haqqında';
			case 'settings.version': return 'Versiya';
			case 'settings.appearanceSection': return 'GÖRÜNÜŞ';
			case 'settings.darkMode': return 'Qara rejim';
			case 'settings.darkModeSubtitle': return 'Həmişə aktiv — açıq hava üçün optimallaşdırılıb';
			case 'settings.darkModeActive': return 'Aktiv';
			case 'settings.audioSection': return 'SɘS';
			case 'settings.tonePlacback': return 'Ton oxutma';
			case 'settings.tonePlaybackSubtitle': return 'Qovma tezliyə sahib xəlis sinus dalğası';
			case 'settings.loopMode': return 'Dövr rejimi';
			case 'settings.loopModeSubtitle': return 'Dayandırılana qədər fasilasız təkrar';
			case 'settings.languageSection': return 'DİL';
			case 'settings.footer': return 'Təbiət səvərləri üçün hazırlandı 🌿';
			case 'categories.insect': return 'Həşərat';
			case 'categories.reptile': return 'Sürünən';
			case 'categories.mammal': return 'Məməli';
			case 'categories.canine': return 'İt cinsi';
			case 'categories.feline': return 'Pişik cinsi';
			case 'months.jan': return 'Yan';
			case 'months.feb': return 'Fev';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Apr';
			case 'months.may': return 'May';
			case 'months.jun': return 'İyn';
			case 'months.jul': return 'İyl';
			case 'months.aug': return 'Avq';
			case 'months.sep': return 'Sen';
			case 'months.oct': return 'Okt';
			case 'months.nov': return 'Noy';
			case 'months.dec': return 'Dek';
			default: return null;
		}
	}
}

extension on _StringsDe {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Mit Hz schützen, in der Natur bleiben';
			case 'nav.discover': return 'Entdecken';
			case 'nav.search': return 'Suchen';
			case 'nav.map': return 'Karte';
			case 'nav.settings': return 'Einstellungen';
			case 'discover.title': return 'Heutige Gefahren';
			case 'discover.swipeHint': return 'Wischen für das Nächste';
			case 'discover.tapHint': return 'Tippen für Details';
			case 'search.placeholder': return 'Tiere suchen...';
			case 'search.noResults': return 'Keine Tiere gefunden';
			case 'search.filterAll': return 'Alle';
			case 'search.filterInsects': return 'Insekten';
			case 'search.filterReptiles': return 'Reptilien';
			case 'search.filterMammals': return 'Säugetiere';
			case 'search.filterCanines': return 'Hunde';
			case 'search.filterFelines': return 'Katzen';
			case 'detail.frequencies': return 'Abwehrfrequenzen';
			case 'detail.about': return 'Über dieses Tier';
			case 'detail.activeSeason': return 'Aktive Saison';
			case 'detail.playTone': return 'Hz-Ton abspielen';
			case 'detail.stopTone': return 'Stopp';
			case 'detail.dangerLow': return 'Geringe Gefahr';
			case 'detail.dangerMedium': return 'Mittlere Gefahr';
			case 'detail.dangerHigh': return 'Hohe Gefahr';
			case 'detail.funFact': return 'Wissenswertes';
			case 'detail.flashDistract': return 'Licht zur Ablenkung';
			case 'detail.flashStop': return 'Licht stoppen';
			case 'detail.flashUnavailable': return 'Taschenlampe auf diesem Gerät nicht verfügbar';
			case 'detail.topCountries': return 'Top-Länder';
			case 'detail.riskGroups': return 'Risiko nach Gruppe';
			case 'detail.riskChildren': return 'Kinder';
			case 'detail.riskElderly': return 'Senioren';
			case 'detail.riskAdults': return 'Erwachsene';
			case 'detail.riskOutdoors': return 'Im Freien';
			case 'detail.mainContinents': return 'Hauptkontinente';
			case 'detail.dangerousAgeGroups': return 'Gefährdete Altersgruppen';
			case 'map.title': return 'Habitatkarte';
			case 'map.viewDetails': return 'Details anzeigen';
			case 'map.searchAnimal': return 'Tier suchen';
			case 'map.filterLabel': return 'Kategorie';
			case 'map.clusterLabel': return 'Tiere';
			case 'settings.title': return 'Einstellungen';
			case 'settings.language': return 'Sprache';
			case 'settings.languageSubtitle': return 'App-Sprache auswählen';
			case 'settings.about': return 'Über';
			case 'settings.version': return 'Version';
			case 'settings.appearanceSection': return 'ERSCHEINUNGSBILD';
			case 'settings.darkMode': return 'Dunkler Modus';
			case 'settings.darkModeSubtitle': return 'Immer aktiv — für den Außenbereich optimiert';
			case 'settings.darkModeActive': return 'Aktiv';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Tonwiedergabe';
			case 'settings.tonePlaybackSubtitle': return 'Reine Sinuswelle bei Primär-Abwehrfrequenz';
			case 'settings.loopMode': return 'Schleifenmodus';
			case 'settings.loopModeSubtitle': return 'Wird nahtlos wiederholt bis zum Stopp';
			case 'settings.languageSection': return 'SPRACHE';
			case 'settings.footer': return 'Für Naturliebhaber gemacht 🌿';
			case 'categories.insect': return 'Insekt';
			case 'categories.reptile': return 'Reptil';
			case 'categories.mammal': return 'Säugetier';
			case 'categories.canine': return 'Hund';
			case 'categories.feline': return 'Katze';
			case 'months.jan': return 'Jan';
			case 'months.feb': return 'Feb';
			case 'months.mar': return 'Mär';
			case 'months.apr': return 'Apr';
			case 'months.may': return 'Mai';
			case 'months.jun': return 'Jun';
			case 'months.jul': return 'Jul';
			case 'months.aug': return 'Aug';
			case 'months.sep': return 'Sep';
			case 'months.oct': return 'Okt';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Dez';
			default: return null;
		}
	}
}

extension on _StringsEs {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Proteja con Hz, quédese en la naturaleza';
			case 'nav.discover': return 'Descubrir';
			case 'nav.search': return 'Buscar';
			case 'nav.map': return 'Mapa';
			case 'nav.settings': return 'Ajustes';
			case 'discover.title': return 'Amenazas de hoy';
			case 'discover.swipeHint': return 'Desliza para el siguiente';
			case 'discover.tapHint': return 'Toca para detalles';
			case 'search.placeholder': return 'Buscar animales...';
			case 'search.noResults': return 'No se encontraron animales';
			case 'search.filterAll': return 'Todos';
			case 'search.filterInsects': return 'Insectos';
			case 'search.filterReptiles': return 'Reptiles';
			case 'search.filterMammals': return 'Mamíferos';
			case 'search.filterCanines': return 'Cánidos';
			case 'search.filterFelines': return 'Félidos';
			case 'detail.frequencies': return 'Frecuencias repelentes';
			case 'detail.about': return 'Sobre este animal';
			case 'detail.activeSeason': return 'Temporada activa';
			case 'detail.playTone': return 'Reproducir tono Hz';
			case 'detail.stopTone': return 'Detener';
			case 'detail.dangerLow': return 'Peligro bajo';
			case 'detail.dangerMedium': return 'Peligro medio';
			case 'detail.dangerHigh': return 'Peligro alto';
			case 'detail.funFact': return 'Dato curioso';
			case 'detail.flashDistract': return 'Flash para distraer';
			case 'detail.flashStop': return 'Detener flash';
			case 'detail.flashUnavailable': return 'Linterna no disponible en este dispositivo';
			case 'detail.topCountries': return 'Países principales';
			case 'detail.riskGroups': return 'Riesgo por grupo';
			case 'detail.riskChildren': return 'Niños';
			case 'detail.riskElderly': return 'Ancianos';
			case 'detail.riskAdults': return 'Adultos';
			case 'detail.riskOutdoors': return 'Al aire libre';
			case 'detail.mainContinents': return 'Continentes principales';
			case 'detail.dangerousAgeGroups': return 'Grupos de edad vulnerables';
			case 'map.title': return 'Mapa de hábitats';
			case 'map.viewDetails': return 'Ver detalles';
			case 'map.searchAnimal': return 'Buscar animal';
			case 'map.filterLabel': return 'Categoría';
			case 'map.clusterLabel': return 'animales';
			case 'settings.title': return 'Ajustes';
			case 'settings.language': return 'Idioma';
			case 'settings.languageSubtitle': return 'Seleccionar idioma';
			case 'settings.about': return 'Acerca de';
			case 'settings.version': return 'Versión';
			case 'settings.appearanceSection': return 'APARIENCIA';
			case 'settings.darkMode': return 'Modo oscuro';
			case 'settings.darkModeSubtitle': return 'Siempre activo — optimizado para uso al aire libre';
			case 'settings.darkModeActive': return 'Activo';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Reproducción de tono';
			case 'settings.tonePlaybackSubtitle': return 'Onda sinusoidal pura en la frecuencia principal de repulsión';
			case 'settings.loopMode': return 'Modo bucle';
			case 'settings.loopModeSubtitle': return 'Se repite sin interrupciones hasta detenerse';
			case 'settings.languageSection': return 'IDIOMA';
			case 'settings.footer': return 'Hecho para los amantes de la naturaleza 🌿';
			case 'categories.insect': return 'Insecto';
			case 'categories.reptile': return 'Reptil';
			case 'categories.mammal': return 'Mamífero';
			case 'categories.canine': return 'Cánido';
			case 'categories.feline': return 'Félido';
			case 'months.jan': return 'Ene';
			case 'months.feb': return 'Feb';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Abr';
			case 'months.may': return 'May';
			case 'months.jun': return 'Jun';
			case 'months.jul': return 'Jul';
			case 'months.aug': return 'Ago';
			case 'months.sep': return 'Sep';
			case 'months.oct': return 'Oct';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Dic';
			default: return null;
		}
	}
}

extension on _StringsFr {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Protégez par Hz, restez en nature';
			case 'nav.discover': return 'Découvrir';
			case 'nav.search': return 'Rechercher';
			case 'nav.map': return 'Carte';
			case 'nav.settings': return 'Paramètres';
			case 'discover.title': return 'Menaces du jour';
			case 'discover.swipeHint': return 'Glissez pour le suivant';
			case 'discover.tapHint': return 'Appuyez pour les détails';
			case 'search.placeholder': return 'Rechercher des animaux...';
			case 'search.noResults': return 'Aucun animal trouvé';
			case 'search.filterAll': return 'Tous';
			case 'search.filterInsects': return 'Insectes';
			case 'search.filterReptiles': return 'Reptiles';
			case 'search.filterMammals': return 'Mammifères';
			case 'search.filterCanines': return 'Canidés';
			case 'search.filterFelines': return 'Félidés';
			case 'detail.frequencies': return 'Fréquences répulsives';
			case 'detail.about': return 'À propos de cet animal';
			case 'detail.activeSeason': return 'Saison active';
			case 'detail.playTone': return 'Jouer la tonalité Hz';
			case 'detail.stopTone': return 'Arrêter';
			case 'detail.dangerLow': return 'Danger faible';
			case 'detail.dangerMedium': return 'Danger moyen';
			case 'detail.dangerHigh': return 'Danger élevé';
			case 'detail.funFact': return 'Le saviez-vous ?';
			case 'detail.flashDistract': return 'Flash pour distraire';
			case 'detail.flashStop': return 'Arrêter le flash';
			case 'detail.flashUnavailable': return 'Lampe de poche non disponible sur cet appareil';
			case 'detail.topCountries': return 'Pays principaux';
			case 'detail.riskGroups': return 'Risque par groupe';
			case 'detail.riskChildren': return 'Enfants';
			case 'detail.riskElderly': return 'Personnes âgées';
			case 'detail.riskAdults': return 'Adultes';
			case 'detail.riskOutdoors': return 'En plein air';
			case 'detail.mainContinents': return 'Continents principaux';
			case 'detail.dangerousAgeGroups': return 'Groupes d\'âge vulnérables';
			case 'map.title': return 'Carte des habitats';
			case 'map.viewDetails': return 'Voir les détails';
			case 'map.searchAnimal': return 'Rechercher un animal';
			case 'map.filterLabel': return 'Catégorie';
			case 'map.clusterLabel': return 'animaux';
			case 'settings.title': return 'Paramètres';
			case 'settings.language': return 'Langue';
			case 'settings.languageSubtitle': return 'Choisir la langue';
			case 'settings.about': return 'À propos';
			case 'settings.version': return 'Version';
			case 'settings.appearanceSection': return 'APPARENCE';
			case 'settings.darkMode': return 'Mode sombre';
			case 'settings.darkModeSubtitle': return 'Toujours actif — optimisé pour une utilisation en extérieur';
			case 'settings.darkModeActive': return 'Actif';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Lecture du ton';
			case 'settings.tonePlaybackSubtitle': return 'Onde sinusoïdale pure à la fréquence de répulsion principale';
			case 'settings.loopMode': return 'Mode boucle';
			case 'settings.loopModeSubtitle': return 'Se répète sans interruption jusqu\'à l\'arrêt';
			case 'settings.languageSection': return 'LANGUE';
			case 'settings.footer': return 'Fait pour les amoureux de la nature 🌿';
			case 'categories.insect': return 'Insecte';
			case 'categories.reptile': return 'Reptile';
			case 'categories.mammal': return 'Mammifère';
			case 'categories.canine': return 'Canidé';
			case 'categories.feline': return 'Félidé';
			case 'months.jan': return 'Jan';
			case 'months.feb': return 'Fév';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Avr';
			case 'months.may': return 'Mai';
			case 'months.jun': return 'Jun';
			case 'months.jul': return 'Jul';
			case 'months.aug': return 'Aoû';
			case 'months.sep': return 'Sep';
			case 'months.oct': return 'Oct';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Déc';
			default: return null;
		}
	}
}

extension on _StringsIt {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Proteggi con Hz, rimani in natura';
			case 'nav.discover': return 'Scopri';
			case 'nav.search': return 'Cerca';
			case 'nav.map': return 'Mappa';
			case 'nav.settings': return 'Impostazioni';
			case 'discover.title': return 'Pericoli di oggi';
			case 'discover.swipeHint': return 'Scorri per il prossimo';
			case 'discover.tapHint': return 'Tocca per i dettagli';
			case 'search.placeholder': return 'Cerca animali...';
			case 'search.noResults': return 'Nessun animale trovato';
			case 'search.filterAll': return 'Tutti';
			case 'search.filterInsects': return 'Insetti';
			case 'search.filterReptiles': return 'Rettili';
			case 'search.filterMammals': return 'Mammiferi';
			case 'search.filterCanines': return 'Canidi';
			case 'search.filterFelines': return 'Felidi';
			case 'detail.frequencies': return 'Frequenze repellenti';
			case 'detail.about': return 'Su questo animale';
			case 'detail.activeSeason': return 'Stagione attiva';
			case 'detail.playTone': return 'Riproduci tono Hz';
			case 'detail.stopTone': return 'Ferma';
			case 'detail.dangerLow': return 'Pericolo basso';
			case 'detail.dangerMedium': return 'Pericolo medio';
			case 'detail.dangerHigh': return 'Pericolo alto';
			case 'detail.funFact': return 'Lo sapevi?';
			case 'detail.flashDistract': return 'Flash per distrarre';
			case 'detail.flashStop': return 'Ferma il flash';
			case 'detail.flashUnavailable': return 'Torcia non disponibile su questo dispositivo';
			case 'detail.topCountries': return 'Paesi principali';
			case 'detail.riskGroups': return 'Rischio per gruppo';
			case 'detail.riskChildren': return 'Bambini';
			case 'detail.riskElderly': return 'Anziani';
			case 'detail.riskAdults': return 'Adulti';
			case 'detail.riskOutdoors': return 'All\'aperto';
			case 'detail.mainContinents': return 'Continenti principali';
			case 'detail.dangerousAgeGroups': return 'Gruppi di età vulnerabili';
			case 'map.title': return 'Mappa degli habitat';
			case 'map.viewDetails': return 'Vedi dettagli';
			case 'map.searchAnimal': return 'Cerca animale';
			case 'map.filterLabel': return 'Categoria';
			case 'map.clusterLabel': return 'animali';
			case 'settings.title': return 'Impostazioni';
			case 'settings.language': return 'Lingua';
			case 'settings.languageSubtitle': return 'Seleziona la lingua';
			case 'settings.about': return 'Info';
			case 'settings.version': return 'Versione';
			case 'settings.appearanceSection': return 'ASPETTO';
			case 'settings.darkMode': return 'Modalità scura';
			case 'settings.darkModeSubtitle': return 'Sempre attiva — ottimizzata per l\'uso all\'aperto';
			case 'settings.darkModeActive': return 'Attiva';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Riproduzione tono';
			case 'settings.tonePlaybackSubtitle': return 'Onda sinusoidale pura alla frequenza repellente principale';
			case 'settings.loopMode': return 'Modalità loop';
			case 'settings.loopModeSubtitle': return 'Ripete senza interruzioni fino all\'arresto';
			case 'settings.languageSection': return 'LINGUA';
			case 'settings.footer': return 'Fatto per gli amanti della natura 🌿';
			case 'categories.insect': return 'Insetto';
			case 'categories.reptile': return 'Rettile';
			case 'categories.mammal': return 'Mammifero';
			case 'categories.canine': return 'Canide';
			case 'categories.feline': return 'Felide';
			case 'months.jan': return 'Gen';
			case 'months.feb': return 'Feb';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Apr';
			case 'months.may': return 'Mag';
			case 'months.jun': return 'Giu';
			case 'months.jul': return 'Lug';
			case 'months.aug': return 'Ago';
			case 'months.sep': return 'Set';
			case 'months.oct': return 'Ott';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Dic';
			default: return null;
		}
	}
}

extension on _StringsPt {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Proteja com Hz, fique na natureza';
			case 'nav.discover': return 'Descobrir';
			case 'nav.search': return 'Pesquisar';
			case 'nav.map': return 'Mapa';
			case 'nav.settings': return 'Configurações';
			case 'discover.title': return 'Perigos de hoje';
			case 'discover.swipeHint': return 'Deslize para o próximo';
			case 'discover.tapHint': return 'Toque para detalhes';
			case 'search.placeholder': return 'Pesquisar animais...';
			case 'search.noResults': return 'Nenhum animal encontrado';
			case 'search.filterAll': return 'Todos';
			case 'search.filterInsects': return 'Insetos';
			case 'search.filterReptiles': return 'Répteis';
			case 'search.filterMammals': return 'Mamíferos';
			case 'search.filterCanines': return 'Canídeos';
			case 'search.filterFelines': return 'Felídeos';
			case 'detail.frequencies': return 'Frequências repelentes';
			case 'detail.about': return 'Sobre este animal';
			case 'detail.activeSeason': return 'Temporada ativa';
			case 'detail.playTone': return 'Reproduzir tom Hz';
			case 'detail.stopTone': return 'Parar';
			case 'detail.dangerLow': return 'Perigo baixo';
			case 'detail.dangerMedium': return 'Perigo médio';
			case 'detail.dangerHigh': return 'Perigo alto';
			case 'detail.funFact': return 'Curiosidade';
			case 'detail.flashDistract': return 'Flash para distrair';
			case 'detail.flashStop': return 'Parar flash';
			case 'detail.flashUnavailable': return 'Lanterna não disponível neste dispositivo';
			case 'detail.topCountries': return 'Principais países';
			case 'detail.riskGroups': return 'Risco por grupo';
			case 'detail.riskChildren': return 'Crianças';
			case 'detail.riskElderly': return 'Idosos';
			case 'detail.riskAdults': return 'Adultos';
			case 'detail.riskOutdoors': return 'Ao ar livre';
			case 'detail.mainContinents': return 'Principais continentes';
			case 'detail.dangerousAgeGroups': return 'Faixas etárias vulneráveis';
			case 'map.title': return 'Mapa de habitats';
			case 'map.viewDetails': return 'Ver detalhes';
			case 'map.searchAnimal': return 'Pesquisar animal';
			case 'map.filterLabel': return 'Categoria';
			case 'map.clusterLabel': return 'animais';
			case 'settings.title': return 'Configurações';
			case 'settings.language': return 'Idioma';
			case 'settings.languageSubtitle': return 'Selecionar idioma';
			case 'settings.about': return 'Sobre';
			case 'settings.version': return 'Versão';
			case 'settings.appearanceSection': return 'APARÊNCIA';
			case 'settings.darkMode': return 'Modo escuro';
			case 'settings.darkModeSubtitle': return 'Sempre ativo — otimizado para uso ao ar livre';
			case 'settings.darkModeActive': return 'Ativo';
			case 'settings.audioSection': return 'AUDIO';
			case 'settings.tonePlacback': return 'Reprodução de tom';
			case 'settings.tonePlaybackSubtitle': return 'Onda senoidal pura na frequência de repulsão principal';
			case 'settings.loopMode': return 'Modo repetição';
			case 'settings.loopModeSubtitle': return 'Repete continuamente até ser parado';
			case 'settings.languageSection': return 'IDIOMA';
			case 'settings.footer': return 'Feito para amantes da natureza 🌿';
			case 'categories.insect': return 'Inseto';
			case 'categories.reptile': return 'Réptil';
			case 'categories.mammal': return 'Mamífero';
			case 'categories.canine': return 'Canídeo';
			case 'categories.feline': return 'Felídeo';
			case 'months.jan': return 'Jan';
			case 'months.feb': return 'Fev';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Abr';
			case 'months.may': return 'Mai';
			case 'months.jun': return 'Jun';
			case 'months.jul': return 'Jul';
			case 'months.aug': return 'Ago';
			case 'months.sep': return 'Set';
			case 'months.oct': return 'Out';
			case 'months.nov': return 'Nov';
			case 'months.dec': return 'Dez';
			default: return null;
		}
	}
}

extension on _StringsRu {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Защита Hz, жизнь на природе';
			case 'nav.discover': return 'Обзор';
			case 'nav.search': return 'Поиск';
			case 'nav.map': return 'Карта';
			case 'nav.settings': return 'Настройки';
			case 'discover.title': return 'Угрозы сегодня';
			case 'discover.swipeHint': return 'Листайте для следующего';
			case 'discover.tapHint': return 'Нажмите для деталей';
			case 'search.placeholder': return 'Поиск животных...';
			case 'search.noResults': return 'Животные не найдены';
			case 'search.filterAll': return 'Все';
			case 'search.filterInsects': return 'Насекомые';
			case 'search.filterReptiles': return 'Рептилии';
			case 'search.filterMammals': return 'Млекопитающие';
			case 'search.filterCanines': return 'Собачьи';
			case 'search.filterFelines': return 'Кошачьи';
			case 'detail.frequencies': return 'Отпугивающие частоты';
			case 'detail.about': return 'Об этом животном';
			case 'detail.activeSeason': return 'Активный сезон';
			case 'detail.playTone': return 'Воспроизвести тон Hz';
			case 'detail.stopTone': return 'Остановить';
			case 'detail.dangerLow': return 'Низкая опасность';
			case 'detail.dangerMedium': return 'Средняя опасность';
			case 'detail.dangerHigh': return 'Высокая опасность';
			case 'detail.funFact': return 'Интересный факт';
			case 'detail.flashDistract': return 'Вспышка для отвлечения';
			case 'detail.flashStop': return 'Остановить вспышку';
			case 'detail.flashUnavailable': return 'Фонарик недоступен на этом устройстве';
			case 'detail.topCountries': return 'Основные страны';
			case 'detail.riskGroups': return 'Риск по группам';
			case 'detail.riskChildren': return 'Дети';
			case 'detail.riskElderly': return 'Пожилые';
			case 'detail.riskAdults': return 'Взрослые';
			case 'detail.riskOutdoors': return 'На открытом воздухе';
			case 'detail.mainContinents': return 'Основные континенты';
			case 'detail.dangerousAgeGroups': return 'Уязвимые возрастные группы';
			case 'map.title': return 'Карта обитания';
			case 'map.viewDetails': return 'Подробнее';
			case 'map.searchAnimal': return 'Поиск животного';
			case 'map.filterLabel': return 'Категория';
			case 'map.clusterLabel': return 'животных';
			case 'settings.title': return 'Настройки';
			case 'settings.language': return 'Язык';
			case 'settings.languageSubtitle': return 'Выберите язык приложения';
			case 'settings.about': return 'О приложении';
			case 'settings.version': return 'Версия';
			case 'settings.appearanceSection': return 'ВНЕШНИЙ ВИД';
			case 'settings.darkMode': return 'Тёмный режим';
			case 'settings.darkModeSubtitle': return 'Всегда включён — оптимизирован для использования на открытом воздухе';
			case 'settings.darkModeActive': return 'Активно';
			case 'settings.audioSection': return 'АУДИО';
			case 'settings.tonePlacback': return 'Воспроизведение тона';
			case 'settings.tonePlaybackSubtitle': return 'Чистая синусоида на основной частоте отпугивания';
			case 'settings.loopMode': return 'Режим повтора';
			case 'settings.loopModeSubtitle': return 'Непрерывно повторяется до остановки';
			case 'settings.languageSection': return 'ЯЗЫК';
			case 'settings.footer': return 'Создано для любителей природы 🌿';
			case 'categories.insect': return 'Насекомое';
			case 'categories.reptile': return 'Рептилия';
			case 'categories.mammal': return 'Млекопитающее';
			case 'categories.canine': return 'Собака';
			case 'categories.feline': return 'Кошка';
			case 'months.jan': return 'Янв';
			case 'months.feb': return 'Фев';
			case 'months.mar': return 'Мар';
			case 'months.apr': return 'Апр';
			case 'months.may': return 'Май';
			case 'months.jun': return 'Июн';
			case 'months.jul': return 'Июл';
			case 'months.aug': return 'Авг';
			case 'months.sep': return 'Сен';
			case 'months.oct': return 'Окт';
			case 'months.nov': return 'Ноя';
			case 'months.dec': return 'Дек';
			default: return null;
		}
	}
}

extension on _StringsTr {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return 'Hz ile koru, doğada kal';
			case 'nav.discover': return 'Keşfet';
			case 'nav.search': return 'Ara';
			case 'nav.map': return 'Harita';
			case 'nav.settings': return 'Ayarlar';
			case 'discover.title': return 'Bugünün tehlikeleri';
			case 'discover.swipeHint': return 'Sonraki için kaydırın';
			case 'discover.tapHint': return 'Detaylar için dokunun';
			case 'search.placeholder': return 'Hayvan ara...';
			case 'search.noResults': return 'Hayvan bulunamadı';
			case 'search.filterAll': return 'Tümü';
			case 'search.filterInsects': return 'Böcekler';
			case 'search.filterReptiles': return 'Sürüngenler';
			case 'search.filterMammals': return 'Memeliler';
			case 'search.filterCanines': return 'Köpekler';
			case 'search.filterFelines': return 'Kediler';
			case 'detail.frequencies': return 'Uzaklaştırma Frekansları';
			case 'detail.about': return 'Bu hayvan hakkında';
			case 'detail.activeSeason': return 'Aktif Mevsim';
			case 'detail.playTone': return 'Hz Tonu Çal';
			case 'detail.stopTone': return 'Durdur';
			case 'detail.dangerLow': return 'Düşük Tehlike';
			case 'detail.dangerMedium': return 'Orta Tehlike';
			case 'detail.dangerHigh': return 'Yüksek Tehlike';
			case 'detail.funFact': return 'İlginç Bilgi';
			case 'detail.flashDistract': return 'Dikkat Dağıtmak İçin Işık';
			case 'detail.flashStop': return 'Işığı Durdur';
			case 'detail.flashUnavailable': return 'Bu cihazda fener mevcut değil';
			case 'detail.topCountries': return 'En Çok Bulunduğu Ülkeler';
			case 'detail.riskGroups': return 'Gruplara Göre Risk';
			case 'detail.riskChildren': return 'Çocuklar';
			case 'detail.riskElderly': return 'Yaşlılar';
			case 'detail.riskAdults': return 'Yetişkinler';
			case 'detail.riskOutdoors': return 'Açık Havada Olanlar';
			case 'detail.mainContinents': return 'Ana Kıtalar';
			case 'detail.dangerousAgeGroups': return 'Risk Altındaki Yaş Grupları';
			case 'map.title': return 'Yaşam Alanı Haritası';
			case 'map.viewDetails': return 'Detayları Gör';
			case 'map.searchAnimal': return 'Hayvan ara';
			case 'map.filterLabel': return 'Kategori';
			case 'map.clusterLabel': return 'hayvan';
			case 'settings.title': return 'Ayarlar';
			case 'settings.language': return 'Dil';
			case 'settings.languageSubtitle': return 'Uygulama dilini seçin';
			case 'settings.about': return 'Hakkında';
			case 'settings.version': return 'Sürüm';
			case 'settings.appearanceSection': return 'GÖRÜNÜM';
			case 'settings.darkMode': return 'Karanlık Mod';
			case 'settings.darkModeSubtitle': return 'Her zaman açık — açık hava kullanımı için optimize edildi';
			case 'settings.darkModeActive': return 'Aktif';
			case 'settings.audioSection': return 'SES';
			case 'settings.tonePlacback': return 'Ton oynatma';
			case 'settings.tonePlaybackSubtitle': return 'Birincil uzaklaştırma frekansında saf sinüs dalgası';
			case 'settings.loopMode': return 'Döngü modu';
			case 'settings.loopModeSubtitle': return 'Durdurulana kadar kesintisiz tekrar';
			case 'settings.languageSection': return 'DİL';
			case 'settings.footer': return 'Doğa severler için yapıldı 🌿';
			case 'categories.insect': return 'Böcek';
			case 'categories.reptile': return 'Sürüngen';
			case 'categories.mammal': return 'Memeli';
			case 'categories.canine': return 'Köpek';
			case 'categories.feline': return 'Kedi';
			case 'months.jan': return 'Oca';
			case 'months.feb': return 'Şub';
			case 'months.mar': return 'Mar';
			case 'months.apr': return 'Nis';
			case 'months.may': return 'May';
			case 'months.jun': return 'Haz';
			case 'months.jul': return 'Tem';
			case 'months.aug': return 'Ağu';
			case 'months.sep': return 'Eyl';
			case 'months.oct': return 'Eki';
			case 'months.nov': return 'Kas';
			case 'months.dec': return 'Ara';
			default: return null;
		}
	}
}

extension on _StringsZh {
	dynamic _flatMapFunction(String path) {
		switch (path) {
			case 'app.name': return 'Repello';
			case 'app.tagline': return '赫兹频率守护，亲近大自然';
			case 'nav.discover': return '发现';
			case 'nav.search': return '搜索';
			case 'nav.map': return '地图';
			case 'nav.settings': return '设置';
			case 'discover.title': return '今日威胁';
			case 'discover.swipeHint': return '滑动查看下一个';
			case 'discover.tapHint': return '点击查看详情';
			case 'search.placeholder': return '搜索动物...';
			case 'search.noResults': return '未找到动物';
			case 'search.filterAll': return '全部';
			case 'search.filterInsects': return '昆虫';
			case 'search.filterReptiles': return '爬行动物';
			case 'search.filterMammals': return '哺乳动物';
			case 'search.filterCanines': return '犬类';
			case 'search.filterFelines': return '猫类';
			case 'detail.frequencies': return '驱赶频率';
			case 'detail.about': return '关于此动物';
			case 'detail.activeSeason': return '活跃季节';
			case 'detail.playTone': return '播放Hz音调';
			case 'detail.stopTone': return '停止';
			case 'detail.dangerLow': return '低危险';
			case 'detail.dangerMedium': return '中危险';
			case 'detail.dangerHigh': return '高危险';
			case 'detail.funFact': return '趣味知识';
			case 'detail.flashDistract': return '闪光分散注意力';
			case 'detail.flashStop': return '停止闪光';
			case 'detail.flashUnavailable': return '此设备不支持手电筒';
			case 'detail.topCountries': return '主要分布国家';
			case 'detail.riskGroups': return '按人群划分的风险';
			case 'detail.riskChildren': return '儿童';
			case 'detail.riskElderly': return '老年人';
			case 'detail.riskAdults': return '成年人';
			case 'detail.riskOutdoors': return '户外活动者';
			case 'detail.mainContinents': return '主要分布大洲';
			case 'detail.dangerousAgeGroups': return '易受害年龄段';
			case 'map.title': return '栖息地地图';
			case 'map.viewDetails': return '查看详情';
			case 'map.searchAnimal': return '搜索动物';
			case 'map.filterLabel': return '类别';
			case 'map.clusterLabel': return '动物';
			case 'settings.title': return '设置';
			case 'settings.language': return '语言';
			case 'settings.languageSubtitle': return '选择应用语言';
			case 'settings.about': return '关于';
			case 'settings.version': return '版本';
			case 'settings.appearanceSection': return '外观';
			case 'settings.darkMode': return '深色模式';
			case 'settings.darkModeSubtitle': return '始终开启 — 专为户外使用优化';
			case 'settings.darkModeActive': return '已开启';
			case 'settings.audioSection': return '音频';
			case 'settings.tonePlacback': return '音调播放';
			case 'settings.tonePlaybackSubtitle': return '主驱递频率的纯正弦波';
			case 'settings.loopMode': return '循环模式';
			case 'settings.loopModeSubtitle': return '停止前无缝循环播放';
			case 'settings.languageSection': return '语言';
			case 'settings.footer': return '为大自然爱好者打造 🌿';
			case 'categories.insect': return '昆虫';
			case 'categories.reptile': return '爬行动物';
			case 'categories.mammal': return '哺乳动物';
			case 'categories.canine': return '犬类';
			case 'categories.feline': return '猫类';
			case 'months.jan': return '1月';
			case 'months.feb': return '2月';
			case 'months.mar': return '3月';
			case 'months.apr': return '4月';
			case 'months.may': return '5月';
			case 'months.jun': return '6月';
			case 'months.jul': return '7月';
			case 'months.aug': return '8月';
			case 'months.sep': return '9月';
			case 'months.oct': return '10月';
			case 'months.nov': return '11月';
			case 'months.dec': return '12月';
			default: return null;
		}
	}
}
