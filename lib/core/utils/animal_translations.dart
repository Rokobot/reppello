import '../../data/models/animal_model.dart';
import '../../i18n/strings.g.dart';

abstract final class AnimalTranslations {
  static String translateName(AnimalModel animal) {
    final locale = LocaleSettings.currentLocale;
    
    final Map<String, Map<AppLocale, String>> dict = {
      'mosquito': {
        AppLocale.en: 'Mosquito',
        AppLocale.az: 'Ağcaqanad',
        AppLocale.tr: 'Sivrisinek',
        AppLocale.ru: 'Комар',
      },
      'horsefly': {
        AppLocale.en: 'Horsefly',
        AppLocale.az: 'Mığmığa (Göy milçək)',
        AppLocale.tr: 'Böcek / Karasinek',
        AppLocale.ru: 'Слепень',
      },
      'wasp': {
        AppLocale.en: 'Wasp',
        AppLocale.az: 'Eşşəkarısı',
        AppLocale.tr: 'Eşek Arısı',
        AppLocale.ru: 'Оса',
      },
      'tick': {
        AppLocale.en: 'Tick',
        AppLocale.az: 'Gənə',
        AppLocale.tr: 'Kene',
        AppLocale.ru: 'Клещ',
      },
      'ant': {
        AppLocale.en: 'Ant',
        AppLocale.az: 'Qarışqa',
        AppLocale.tr: 'Karınca',
        AppLocale.ru: 'Муравей',
      },
      'cockroach': {
        AppLocale.en: 'Cockroach',
        AppLocale.az: 'Tarakan',
        AppLocale.tr: 'Hamam Böceği',
        AppLocale.ru: 'Таракан',
      },
      'common-viper': {
        AppLocale.en: 'Common Viper',
        AppLocale.az: 'Adi gürzə',
        AppLocale.tr: 'Engerek Yılanı',
        AppLocale.ru: 'Обыкновенная гадюка',
      },
      'grass-snake': {
        AppLocale.en: 'Grass Snake',
        AppLocale.az: 'Su ilanı',
        AppLocale.tr: 'Su Yılanı',
        AppLocale.ru: 'Уж обыкновенный',
      },
      'smooth-snake': {
        AppLocale.en: 'Smooth Snake',
        AppLocale.az: 'Girdə ilan',
        AppLocale.tr: 'Pürüzsüz Yılan',
        AppLocale.ru: 'Медянка обыкновенная',
      },
      'domestic-dog': {
        AppLocale.en: 'Domestic Dog',
        AppLocale.az: 'Ev iti',
        AppLocale.tr: 'Evcil Köpek',
        AppLocale.ru: 'Домашняя собака',
      },
      'wolf': {
        AppLocale.en: 'Wolf',
        AppLocale.az: 'Canavar',
        AppLocale.tr: 'Kurt',
        AppLocale.ru: 'Волк',
      },
      'jackal': {
        AppLocale.en: 'Jackal',
        AppLocale.az: 'Çaqqal',
        AppLocale.tr: 'Çakal',
        AppLocale.ru: 'Шакал',
      },
      'fox': {
        AppLocale.en: 'Fox',
        AppLocale.az: 'Tülkü',
        AppLocale.tr: 'Tilki',
        AppLocale.ru: 'Лиса',
      },
      'domestic-cat': {
        AppLocale.en: 'Domestic Cat',
        AppLocale.az: 'Ev pişiyi',
        AppLocale.tr: 'Evcil Kedi',
        AppLocale.ru: 'Домашняя кошка',
      },
      'wild-boar': {
        AppLocale.en: 'Wild Boar',
        AppLocale.az: 'Vəhşi qaban',
        AppLocale.tr: 'Yaban Domuzu',
        AppLocale.ru: 'Кабан',
      },
      'bear': {
        AppLocale.en: 'Bear',
        AppLocale.az: 'Ayı',
        AppLocale.tr: 'Ayı',
        AppLocale.ru: 'Медведь',
      },
      'deer': {
        AppLocale.en: 'Deer',
        AppLocale.az: 'Maral',
        AppLocale.tr: 'Geyik',
        AppLocale.ru: 'Олень',
      },
      'rat': {
        AppLocale.en: 'Rat',
        AppLocale.az: 'Siçovul',
        AppLocale.tr: 'Lağım Faresi',
        AppLocale.ru: 'Крыса',
      },
      'crow': {
        AppLocale.en: 'Crow',
        AppLocale.az: 'Qarğa',
        AppLocale.tr: 'Karga',
        AppLocale.ru: 'Ворона',
      },
      'mole': {
        AppLocale.en: 'Mole',
        AppLocale.az: 'Köstəbək',
        AppLocale.tr: 'Köstebek',
        AppLocale.ru: 'Крот',
      }
    };

    return dict[animal.id]?[locale] ?? animal.name;
  }

  static String translateDescription(AnimalModel animal) {
    final locale = LocaleSettings.currentLocale;

    final Map<String, Map<AppLocale, String>> dict = {
      'mosquito': {
        AppLocale.en: 'Mosquitoes are sensitive to high-frequency ultrasonic tones that mimic the wing-beat frequencies of their natural predators. Frequencies around 17–18 kHz are known to deter females seeking hosts.',
        AppLocale.az: 'Ağcaqanadlar öz təbii yırtıcılarının qanad çalma tezliyini təqlid edən yüksək tezlikli ultrasəs səslərinə həssasdırlar. Təxminən 17–18 kHz tezlikdəki səslər dişləyən dişi ağcaqanadları uzaqlaşdırmaq üçün effektivdir.',
        AppLocale.tr: 'Sivrisinekler, doğal avcılarının kanat çırpma frekanslarını taklit eden yüksek frekanslı ultrasonik seslere karşı hassastır. 17-18 kHz civarındaki frekansların ısıran dişi sivrisinekleri caydırdığı bilinmektedir.',
        AppLocale.ru: 'Комары чувствительны к высокочастотным ультразвуковым тонам, имитирующим частоту взмахов крыльев их естественных хищников. Известно, что частоты в районе 17–18 кГц отпугивают кусающих самок.',
      },
      'horsefly': {
        AppLocale.en: 'Horseflies rely on visual and heat detection. Ultrasonic frequencies above 15 kHz disrupt their orientation and deter approach.',
        AppLocale.az: 'Göy milçəklər (hünnülər) hərəkət və istilik vasitəsilə hədəflərini təyin edirlər. 15 kHz-dən yuxarı ultrasəs tezlikləri onun istiqamətini pozur və yaxınlaşmalarının qarşısını alır.',
        AppLocale.tr: 'Karasinekler görsel ve ısı algılamasına güvenir. 15 kHz üzerindeki ultrasonik frekanslar yönlerini bozar ve yaklaşmalarını engeller.',
        AppLocale.ru: 'Слепни полагаются на визуальное и тепловое обнаружение. Ультразвуковые частоты выше 15 кГц нарушают их ориентацию и препятствуют приближению.',
      },
      'wasp': {
        AppLocale.en: 'Wasps communicate aggression via low-frequency vibration signals. High ultrasonic tones above 19 kHz can interfere with their navigation and colony communication.',
        AppLocale.az: 'Eşşəkarıları təcavüzkarlıqlarını aşağı tezlikli vibrasiya siqnalları ilə bildirirlər. 19 kHz-dən yuxarı olan ultrasəs siqnalları onların oriyentasiya qabiliyyətinə və yuva rabitəsinə mane olur.',
        AppLocale.tr: 'Eşek arıları saldırganlıklarını düşük frekanslı titreşim sinyalleriyle iletirler. 19 kHz üzerindeki ultrasonik sesler yön bulmalarını ve koloni iletişimini engelleyebilir.',
        AppLocale.ru: 'Осы передают агрессию с помощью низкочастотных вибрационных сигналов. Высокие ультразвуковые тона выше 19 кГц могут мешать их навигации и общению в колонии.',
      },
      'tick': {
        AppLocale.en: 'Ticks are sensitive to vibrations in the 16–18 kHz range, which disrupt their host-seeking behavior (questing) on vegetation tips.',
        AppLocale.az: 'Gənələr 16–18 kHz diapazonundakı vibrasiyalara qarşı olduqca həssasdırlar. Bu tezliklər onların bitki üzərində hədəf axtarma davranışlarını dayandırır.',
        AppLocale.tr: 'Keneler, bitki uçlarında konakçı arama davranışlarını bozan 16-18 kHz aralığındaki titreşimlere karşı hassastır.',
        AppLocale.ru: 'Клещи чувствительны к вибрациям в диапазоне 16–18 кГц, которые нарушают их поведение при поиске хозяина на кончиках растительности.',
      },
      'ant': {
        AppLocale.en: 'Ultrasonic frequencies above 20 kHz can interfere with the vibrational signals ants use to coordinate foraging and nest defense.',
        AppLocale.az: '20 kHz-dən yuxarı ultrasəs tezlikləri qarışqaların qida axtarışını və yuva müdafiəsini koordinasiya etmək üçün istifadə etdikləri feromon izlərini və vibrasiya siqnallarını sıradan çıxarır.',
        AppLocale.tr: '20 kHz üzerindeki ultrasonik frekanslar, karıncaların yiyecek arama ve yuva savunmasını koordine etmek için kullandıkları titreşim sinyallerini bozabilir.',
        AppLocale.ru: 'Ультразвуковые частоты выше 20 кГц могут мешать вибрационным сигналам, которые муравьи используют для координации поиска пищи и защиты гнезда.',
      },
      'cockroach': {
        AppLocale.en: 'Cockroaches are highly sensitive to ultrasound. Frequencies between 22–35 kHz trigger escape behavior and long-term avoidance of treated areas.',
        AppLocale.az: 'Tarakanlar ultrasəs dalğalarına yüksək dərəcədə həssasdırlar. 22–35 kHz tezlikləri onlarda qaçış instinktini işə salır və həmin ərazidən uzunmüddətli uzaqlaşdırır.',
        AppLocale.tr: 'Hamam böcekleri ultrasona karşı oldukça hassastır. 22-35 kHz arasındaki frekanslar kaçış davranışını ve bölgeden uzun süreli kaçınmayı tetikler.',
        AppLocale.ru: 'Тараканы очень чувствительны к ультразвуку. Частоты между 22–35 кГц вызывают поведение бегства и долгосрочное избегание обработанных зон.',
      },
      'common-viper': {
        AppLocale.en: 'Snakes detect ground-borne vibrations through their jawbones. Low-frequency ground vibrations (200–600 Hz) cause them to retreat rapidly. Stomping the ground has the same effect.',
        AppLocale.az: 'İlanlar yeraltı vibrasiyaları çənə sümükləri vasitəsilə hiss edirlər. Aşağı tezlikli yeraltı vibrasiyalar (200–600 Hz) onların sürətlə uzaqlaşmasına səbəb olur. Ayaqları yerə vurmaq da eyni təsiri göstərir.',
        AppLocale.tr: 'Yılanlar yer titreşimlerini çene kemikleriyle algılar. Düşük frekanslı yer titreşimleri (200-600 Hz) hızla geri çekilmelerine neden olur. Yere sert basmak da aynı etkiyi yapar.',
        AppLocale.ru: 'Змеи улавливают вибрации почвы через челюстные кости. Низкочастотные вибрации земли (200–600 Гц) заставляют их быстро отступать. Топот по земле дает тот же эффект.',
      },
      'grass-snake': {
        AppLocale.en: 'The grass snake is a non-venomous species that relies on vibration detection for predator awareness. Ground frequencies of 300–700 Hz prompt it to flee.',
        AppLocale.az: 'Su ilanı zəhərsiz bir növdür və yırtıcıları hiss etmək üçün vibrasiya deteksiyasına güvənir. 300–700 Hz yeraltı vibrasiyalar onu qaçmağa sövq edir.',
        AppLocale.tr: 'Su yılanı, avcılardan kaçınmak için titreşim algılamasına güvenen zehirsiz bir türdür. 300-700 Hz yer frekansları kaçmasını sağlar.',
        AppLocale.ru: 'Уж обыкновенный — неядовитый вид, который полагается на обнаружение вибрации для предупреждения о хищниках. Земные частоты 300–700 Гц заставляют его спасаться бегством.',
      },
      'smooth-snake': {
        AppLocale.en: 'The smooth snake is a rare, harmless species found in heathland. It detects danger through ground vibrations and will quickly retreat from low-frequency tones.',
        AppLocale.az: 'Girdə ilan nadir tapılan, zərərsiz bir növdür. Təhlükəni yeraltı vibrasiyalarla hiss edir və aşağı tezlikli səslərdən sürətlə qaçır.',
        AppLocale.tr: 'Pürüzsüz yılan funda arazilerinde bulunan nadir, zararsız bir türdür. Tehlikeyi yer titreşimleriyle algılar ve düşük frekanslı seslerden hızla kaçar.',
        AppLocale.ru: 'Медянка — редкий, безвредный вид змей. Она обнаруживает опасность по вибрациям земли и быстро отступает от низкочастотных звуков.',
      },
      'domestic-dog': {
        AppLocale.en: 'Dogs hear up to 65 kHz, far beyond human range. Frequencies between 25–30 kHz cause significant discomfort and can be used to deter aggressive animals without causing lasting harm.',
        AppLocale.az: 'İtlər 65 kHz-ə qədər olan səsləri eşidir və bu, insan eşitmə diapazonundan çox kənardır. 25–30 kHz arası tezliklər onlara ciddi narahatlıq yaradaraq zərər vermədən uzaqlaşdırır.',
        AppLocale.tr: 'Köpekler, insan sınırının çok ötesinde 65 kHz\'e kadar duyarlar. 25-30 kHz arasındaki frekanslar ciddi rahatsızlık verir ve kalıcı zarar vermeden saldırgan hayvanları caydırabilir.',
        AppLocale.ru: 'Собаки слышат до 65 кГц, что далеко за пределами человеческого слуха. Частоты между 25–30 кГц вызывают значительный дискомфорт и могут использоваться для отпугивания без вреда.',
      },
      'wolf': {
        AppLocale.en: 'Wolves have acute hearing and are sensitive to ultrasonic frequencies. Tones in the 25–35 kHz range cause discomfort and can disrupt pack coordination.',
        AppLocale.az: 'Canavarlar iti eşitmə qabiliyyətinə malikdirlər və ultrasəs tezliklərinə qarşı həssasdırlar. 25–35 kHz diapazonundakı səslər canavar sürüsünün koordinasiyasını pozur.',
        AppLocale.tr: 'Kurtlar keskin bir işitmeye sahiptir ve ultrasonik frekanslara karşı hassastır. 25-35 kHz aralığındaki sesler rahatsızlık verir ve sürü koordinasyonunu bozabilir.',
        AppLocale.ru: 'Волки обладают острым слухом и чувствительны к ультразвуку. Тона в диапазоне 25–35 кГц вызывают дискомфорт и могут нарушить координацию стаи.',
      },
      'jackal': {
        AppLocale.en: 'Jackals are opportunistic predators with sensitive hearing. Frequencies in the 22–28 kHz range deter approach and can discourage den establishment near campsites.',
        AppLocale.az: 'Çaqqallar çox həssas eşitmə qabiliyyətinə malik yırtıcılardır. 22–28 kHz diapazonundakı səslər onların çadır düşərgələrinə yaxınlaşmasının qarşısını alır.',
        AppLocale.tr: 'Çakallar, hassas işitmeye sahip fırsatçı avcılardır. 22-28 kHz aralığındaki frekanslar yaklaşmalarını önler ve kamp alanlarının yakınına yuva kurmalarını engeller.',
        AppLocale.ru: 'Шакалы — оппортунистические хищники с чутким слухом. Частоты в диапазоне 22–28 кГц препятствуют их приближению и мешают устраивать логовища близ стоянок.',
      },
      'fox': {
        AppLocale.en: 'Foxes are highly adaptable and cautious. Ultrasonic deterrents in the 20–30 kHz range are effective at keeping them away from camps and food stores.',
        AppLocale.az: 'Tülkülər son dərəcə ehtiyatlı və uyğunlaşa bilən heyvanlardır. 20–30 kHz aralığındakı ultrasəs dalğaları onları düşərgələrdən və qida anbarlarından uzaq saxlayır.',
        AppLocale.tr: 'Tilkiler son derece uyumlu ve temkinlidir. 20-30 kHz aralığındaki ultrasonik caydırıcılar, onları kamplardan ve yiyecek depolarından uzak tutmada etkilidir.',
        AppLocale.ru: 'Лисы очень легко адаптируются и осторожны. Ультразвуковые отпугиватели в диапазоне 20–30 кГц эффективны для предотвращения их визитов к лагерям и запасам еды.',
      },
      'domestic-cat': {
        AppLocale.en: 'Cats can hear up to 65 kHz. Frequencies in the 25–30 kHz range cause discomfort without harm, making them effective for deterring cats from specific areas.',
        AppLocale.az: 'Pişiklər 65 kHz-ə qədər səsləri eşidir. 25–30 kHz diapazonundakı tezliklər pişiklərə heç bir zərər vermədən onları müəyyən ərazilərdən uzaqlaşdırmaq üçün effektivdir.',
        AppLocale.tr: 'Kediler 65 kHz\'e kadar duyabilir. 25-30 kHz aralığındaki frekanslar zarar vermeden rahatsızlığa neden olur, kedileri belirli alanlardan uzaklaştırmada etkilidir.',
        AppLocale.ru: 'Кошки могут слышать до 65 кГц. Частоты в диапазоне 25–30 кГц вызывают дискомфорт без вреда, что делает их эффективными для отпугивания кошек от зон.',
      },
      'wild-boar': {
        AppLocale.en: 'Wild boars are powerful and unpredictable. A combination of high-frequency ultrasonic tones and mimicked alarm calls can effectively deter them from approaching campsites.',
        AppLocale.az: 'Vəhşi qabanlar güclü və gözlənilməzdir. Yüksək tezlikli ultrasəs tonları və süni təhlükə səsi təqlidi onları düşərgələrdən uzaq saxlamağa kömək edir.',
        AppLocale.tr: 'Yaban domuzları güçlü ve öngörülemezdir. Yüksek frekanslı ultrasonik sesler ve taklit alarm çağrılarının birleşimi, kamp alanlarına yaklaşmalarını engelleyebilir.',
        AppLocale.ru: 'Дикие кабаны сильны и непредсказуемы. Сочетание высокочастотных ультразвуковых тонов и имитации предупреждающих криков может эффективно удерживать их вдали от лагеря.',
      },
      'bear': {
        AppLocale.en: 'Brown bears have excellent hearing. While not fully deterred by sound alone, ultrasonic frequencies combined with other deterrents create an effective barrier. Always follow official bear safety guidelines.',
        AppLocale.az: 'Qonur ayılar mükəmməl eşitmə qabiliyyətinə malikdirlər. Tək səs dalğaları kifayət etməsə də, digər vasitələrlə birlikdə ultrasəs tezlikləri effektiv baryer yaradır. Həmişə rəsmi təhlükəsizlik qaydalarına riayət edin.',
        AppLocale.tr: 'Bozayıların mükemmel işitme duyusu vardır. Sadece sesle tamamen caydırılamasalar da, diğer caydırıcılarla birleştirilen ultrasonik frekanslar etkili bir engel oluşturur.',
        AppLocale.ru: 'Бурые медведи обладают отличным слухом. Хотя один только звук не отпугивает их полностью, ультразвуковые частоты в сочетании с другими мерами создают барьер.',
      },
      'deer': {
        AppLocale.en: 'Deer are highly alert to unusual sounds. Frequencies in the 8–12 kHz range trigger alertness, while 15–20 kHz causes them to flee — useful for protecting crops and garden areas.',
        AppLocale.az: 'Marallar qeyri-adi səslərə qarşı olduqca həssasdırlar. 8–12 kHz tezlikləri maralları həyəcanlandırır, 15–20 kHz tezlikləri isə onları qaçmağa məcbur edir - əkin sahələrini qorumaq üçün faydalıdır.',
        AppLocale.tr: 'Geyikler olağandışı seslere karşı son derece tetiktedir. 8-12 kHz aralığındaki frekanslar uyarılmayı tetiklerken, 15-20 kHz kaçmalarına neden olur.',
        AppLocale.ru: 'Олени очень чутки к необычным звукам. Частоты в диапазоне 8–12 кГц вызывают настороженность, тогда как 15–20 кГц заставляют их бежать — полезно для защиты посевов.',
      },
      'rat': {
        AppLocale.en: 'Rats are highly sensitive to ultrasound and use it for communication. Frequencies in the 18–22 kHz range cause significant distress and lead to long-term avoidance of treated areas.',
        AppLocale.az: 'Siçovullar ultrasəsə yüksək dərəcədə həssasdırlar və ondan öz aralarında ünsiyyət üçün istifadə edirlər. 18–22 kHz tezlikləri onlarda güclü narahatlıq yaradır və ərazidən uzaqlaşdırır.',
        AppLocale.tr: 'Fareler ultrasona karşı çok hassastır ve bunu iletişim için kullanırlar. 18-22 kHz aralığındaki frekanslar ciddi sıkıntıya neden olur ve uzun süreli kaçınma sağlar.',
        AppLocale.ru: 'Крысы высокочувствительны к ультразвуку и используют его для общения. Частоты в диапазоне 18–22 кГц вызывают значительный стресс и приводят к избеганию мест обитания.',
      },
      'crow': {
        AppLocale.en: 'Crows are highly intelligent and quickly adapt to threats. Playing distress calls in the 1–3 kHz range is most effective. They can recognize and remember specific alarm patterns.',
        AppLocale.az: 'Qarğalar çox ağıllıdırlar və təhlükələrə tez uyğunlaşırlar. 1–3 kHz diapazonundakı süni təhlükə səslərinin səsləndirilməsi onları uzaqlaşdırmaq üçün ən effektiv yoldur. İnsan üzlərini də tanıya bilirlər.',
        AppLocale.tr: 'Kargalar son derece zekidir ve tehditlere hızla adapte olurlar. 1-3 kHz aralığında tehlike çağrıları çalmak en etkilisidir. Belirli alarm kalıplarını tanıp hatırlayabilirler.',
        AppLocale.ru: 'Вороны умны и быстро адаптируются к угрозам. Воспроизведение сигналов бедствия в диапазоне 1–3 кГц наиболее эффективно. Они помнят лица людей и сигналы тревоги.',
      },
      'mole': {
        AppLocale.en: 'Moles are highly sensitive to ground vibrations, which they use to detect prey. Ground vibrations of 400–800 Hz disrupt tunneling activity and encourage them to relocate away from the source.',
        AppLocale.az: 'Köstəbəklər qidalarını tapmaq üçün yeraltı vibrasiyalara güvənirlər. 400–800 Hz yeraltı vibrasiyaları onların tunel qazma fəaliyyətini pozur və uzaqlaşdırır.',
        AppLocale.tr: 'Köstebekler, avlarını tespit etmek için yer titreşimlerine karşı son derece hassastır. 400-800 Hz yer titreşimleri tünel kazma faaliyetlerini engeller ve uzaklaşmalarını sağlar.',
        AppLocale.ru: 'Кроты чувствительны к вибрациям земли, которые используют для поиска добычи. Земные колебания 400–800 Гц нарушают рытье ходов и побуждают их переселиться.',
      }
    };

    return dict[animal.id]?[locale] ?? animal.description;
  }

  static String translateFunFact(AnimalModel animal) {
    final locale = LocaleSettings.currentLocale;

    final Map<String, Map<AppLocale, String>> dict = {
      'mosquito': {
        AppLocale.en: 'Only female mosquitoes bite; males feed exclusively on nectar.',
        AppLocale.az: 'Yalnız dişi ağcaqanadlar dişləyir; erkək ağcaqanadlar isə yalnız çiçək nektarı ilə qidalanır.',
        AppLocale.tr: 'Sadece dişi sivrisinekler ısırır; erkekler sadece nektarla beslenir.',
        AppLocale.ru: 'Кусают только самки комаров; самцы питаются исключительно нектаром.',
      },
      'horsefly': {
        AppLocale.en: 'A horsefly bite can pierce thick animal skin with its scissor-like mouthparts.',
        AppLocale.az: 'Göy milçəyin dişləməsi qayçı tipli çənə quruluşu sayəsində heyvanların qalın dərisini asanlıqla dələ bilər.',
        AppLocale.tr: 'Bir karasinek ısırığı, makas benzeri ağız parçalarıyla kalın hayvan derisini delebilir.',
        AppLocale.ru: 'Укус слепня может пробить толстую кожу животного благодаря ножницеобразному ротовому аппарату.',
      },
      'wasp': {
        AppLocale.en: 'Wasps can sting multiple times, unlike honeybees which die after one sting.',
        AppLocale.az: 'Arılardan fərqli olaraq, eşşəkarıları insanı bir neçə dəfə dalaya bilir və bundan sonra ölmürlər.',
        AppLocale.tr: 'Eşek arıları, tek bir sokmadan sonra ölen bal arılarının aksine, defalarca sokabilir.',
        AppLocale.ru: 'Осы могут жалить несколько раз, в отличие от пчел, которые умирают после одного укуса.',
      },
      'tick': {
        AppLocale.en: 'Ticks can survive up to a year without feeding by entering a dormant state.',
        AppLocale.az: 'Gənələr heç bir qida qəbul etmədən aktivliyini dayandıraraq bir ilə qədər sağ qala bilirlər.',
        AppLocale.tr: 'Keneler, uyku durumuna geçerek beslenmeden bir yıla kadar hayatta kalabilirler.',
        AppLocale.ru: 'Клещи могут выживать до года без питания, впадая в состояние спячки.',
      },
      'ant': {
        AppLocale.en: 'Ants can carry objects 50 times their own body weight.',
        AppLocale.az: 'Qarışqalar öz bədən çəkilərindən 50 dəfəyə qədər ağır olan yükləri qaldırıb daşıya bilirlər.',
        AppLocale.tr: 'Karıncalar kendi vücut ağırlıklarının 50 katı kadar ağırlıktaki nesneleri taşıyabilirler.',
        AppLocale.ru: 'Муравьи могут переносить предметы, в 50 раз превышающие их собственный вес.',
      },
      'cockroach': {
        AppLocale.en: 'Cockroaches have been around for over 300 million years, predating the dinosaurs.',
        AppLocale.az: 'Tarakanlar dinozavrlardan əvvəl də mövcud olub və 300 milyon ildən çoxdur ki, yer üzündə yaşayırlar.',
        AppLocale.tr: 'Hamam böcekleri dinozorlardan önce, 300 milyon yılı aşkın bir süredir varlıklarını sürdürmektedirler.',
        AppLocale.ru: 'Тараканы существуют более 300 миллионов лет, то есть они появились раньше динозавров.',
      },
      'common-viper': {
        AppLocale.en: 'Vipers are the only venomous snake native to most of Europe.',
        AppLocale.az: 'Gürzələr Avropanın əksər hissəsində yeganə yerli zəhərli ilan növüdür.',
        AppLocale.tr: 'Engerekler, Avrupa\'nın çoğuna özgü tek zehirli yılan türüdür.',
        AppLocale.ru: 'Гадюки — единственные ядовитые змеи, обитающие на большей части территории Европы.',
      },
      'grass-snake': {
        AppLocale.en: 'Grass snakes play dead (thanatosis) when threatened, releasing a foul odor.',
        AppLocale.az: 'Təhlükə anında su ilanları ölü taklidi edirlər və pis qoxulu maye ifraz edərək düşmənlərini aldadırlar.',
        AppLocale.tr: 'Su yılanları tehdit edildiklerinde kötü bir koku salarak ölü taklidi (tanatoz) yaparlar.',
        AppLocale.ru: 'Ужи при угрозе притворяются мертвыми (танатоз), выделяя неприятный запах.',
      },
      'smooth-snake': {
        AppLocale.en: 'The smooth snake is one of the rarest reptiles in Central Europe.',
        AppLocale.az: 'Girdə ilan Mərkəzi Avropanın ən nadir sürünən növlərindən biri hesab olunur.',
        AppLocale.tr: 'Pürüzsüz yılan, Orta Avrupa\'daki en nadir sürüngenlerden biridir.',
        AppLocale.ru: 'Медянка — одна из самых редких рептилий в Центральной Европе.',
      },
      'domestic-dog': {
        AppLocale.en: 'Dogs can hear sounds from up to four times the distance of human ears.',
        AppLocale.az: 'İtlər səsləri insan qulağının eşidə bildiyindən dörd dəfə daha uzaq məsafədən eşidə bilirlər.',
        AppLocale.tr: 'Köpekler, insan kulağına göre dört kat daha uzak mesafedeki sesleri duyabilirler.',
        AppLocale.ru: 'Собаки могут слышать звуки на расстоянии в четыре раза большем, чем уши человека.',
      },
      'wolf': {
        AppLocale.en: "A wolf pack's territory can range from 50 to over 1,000 square miles.",
        AppLocale.az: 'Bir canavar sürüsünün ərazisi 130-dan 2500 kvadrat kilometrə qədər dəyişə bilər.',
        AppLocale.tr: 'Bir kurt sürüsünün bölgesi 130 ile 2500 kilometrekare arasında değişebilir.',
        AppLocale.ru: 'Территория волчьей стаи может составлять от 130 до более чем 2500 квадратных километров.',
      },
      'jackal': {
        AppLocale.en: 'Jackals are monogamous and typically mate for life.',
        AppLocale.az: 'Çaqqallar monoqamdırlar və adətən ömürlərinin sonuna qədər eyni tərəfdaşla cütləşirlər.',
        AppLocale.tr: 'Çakallar tekeşlidir ve genellikle yaşam boyu eş olarak kalırlar.',
        AppLocale.ru: 'Шакалы моногамны и обычно образуют пары на всю жизнь.',
      },
      'fox': {
        AppLocale.en: "Foxes use the Earth's magnetic field to judge distance when hunting.",
        AppLocale.az: 'Tülkülər ov edərkən məsafəni hesablamaq üçün Yerin maqnit sahəsindən istifadə edirlər.',
        AppLocale.tr: 'Tilkiler avlanırken mesafeyi tahmin etmek için Dünya\'nın manyetik alanından istifadə ederler.',
        AppLocale.ru: 'Лисы используют магнитное поле Земли для оценки расстояния во время охоты.',
      },
      'domestic-cat': {
        AppLocale.en: 'Cats can rotate their ears 180 degrees to pinpoint sound sources.',
        AppLocale.az: 'Pişiklər səs mənbəyini dəqiq tapmaq üçün qulaqlarını 180 dərəcədə döndərə bilirlər.',
        AppLocale.tr: 'Kediler ses kaynaklarını tam olarak belirlemek için kulaklarını 180 derece döndürebilirler.',
        AppLocale.ru: 'Кошки могут поворачивать уши на 180 градусов для точного определения источников звука.',
      },
      'wild-boar': {
        AppLocale.en: 'Wild boars can run at speeds up to 40 km/h despite their stocky build.',
        AppLocale.az: 'Vəhşi qabanlar ağır bədən quruluşlarına baxmayaraq saatda 40 km-ə qədər sürətlə qaça bilirlər.',
        AppLocale.tr: 'Yaban domuzları, tıknaz yapılarına rağmen 40 km/saat hıza ulaşabilirler.',
        AppLocale.ru: 'Кабаны могут развивать скорость до 40 км/ч, несмотря на свое приземистое телосложение.',
      },
      'bear': {
        AppLocale.en: 'Bears have a sense of smell that is seven times stronger than a bloodhound.',
        AppLocale.az: 'Ayıların iybilmə qabiliyyəti ən güclü ov itlərindən belə yeddi dəfə daha güclüdür.',
        AppLocale.tr: 'Ayıların koku alma duyusu, av köpeklerinden yedi kat daha güçlüdür.',
        AppLocale.ru: 'У медведей обоняние в семь раз сильнее, чем у ищейки (бладхаунда).',
      },
      'deer': {
        AppLocale.en: 'Deer can jump over 3 meters high and 9 meters in a single bound.',
        AppLocale.az: 'Marallar bir sıçrayışla 3 metrdən çox hündürlüyə və 9 metr məsafəyə atlana bilirlər.',
        AppLocale.tr: 'Geyikler tek bir sıçrayışta 3 metre yükseğe ve 9 metre uzağa atlayabilirler.',
        AppLocale.ru: 'Олени могут прыгать более чем на 3 метра в высоту и на 9 метров в длину за один прыжок.',
      },
      'rat': {
        AppLocale.en: 'Rats communicate extensively using ultrasonic frequencies above 20 kHz.',
        AppLocale.az: 'Siçovullar 20 kHz-dən yuxarı ultrasəs tezlikləri vasitəsilə geniş şəkildə ünsiyyət qururlar.',
        AppLocale.tr: 'Fareler 20 kHz üzerindeki ultrasonik frekansları kullanarak yoğun bir şekilde iletişim kurarlar.',
        AppLocale.ru: 'Крысы активно общаются, используя ультразвуковые частоты выше 20 кГц.',
      },
      'crow': {
        AppLocale.en: 'Crows can recognize and remember human faces for years.',
        AppLocale.az: 'Qarğalar illər boyu insanların üzlərini tanıya və yadda saxlaya bilirlər.',
        AppLocale.tr: 'Kargalar insan yüzlerini yıllarca tanıyıp hatırlayabilir.',
        AppLocale.ru: 'Вороны могут узнавать и помнить лица людей в течение многих лет.',
      },
      'mole': {
        AppLocale.en: 'A mole can dig up to 20 meters of tunnel per day.',
        AppLocale.az: 'Bir köstəbək cəmi bir gün ərzində 20 metrə qədər yeni tunel qaza bilər.',
        AppLocale.tr: 'Bir köstebek günde 20 metreye kadar tünel kazabilir.',
        AppLocale.ru: 'Крот может прорыть до 20 метров туннеля за один день.',
      }
    };

    return dict[animal.id]?[locale] ?? animal.funFact;
  }
}
