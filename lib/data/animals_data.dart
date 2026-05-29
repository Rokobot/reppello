import 'models/animal_model.dart';
import 'models/enums.dart';
import 'models/habitat_zone.dart';
import 'models/hz_frequency.dart';

final List<AnimalModel> kAnimals = [
  // ── INSECTS ──────────────────────────────────────────────────────────────
  AnimalModel(
    id: 'mosquito',
    name: 'Mosquito',
    scientificName: 'Culicidae',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.high,
    emoji: '🦟',
    frequencies: [
      HzFrequency(label: 'Primary repel', minHz: 17000, maxHz: 18000, effectLevel: 0.95),
      HzFrequency(label: 'Discomfort range', minHz: 14000, maxHz: 16000, effectLevel: 0.70),
      HzFrequency(label: 'Male-mimicking tone', minHz: 400, maxHz: 500, effectLevel: 0.55),
    ],
    activeMonths: [5, 6, 7, 8, 9],
    description:
        'Mosquitoes are sensitive to high-frequency ultrasonic tones that mimic '
        'the wing-beat frequencies of their natural predators. Frequencies around '
        '17–18 kHz are known to deter females seeking hosts.',
    funFact: 'Only female mosquitoes bite; males feed exclusively on nectar.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇧🇷', 'name': 'Brazil', 'prevalence': 0.98},
      {'flag': '🇮🇳', 'name': 'India', 'prevalence': 0.95},
      {'flag': '🇳🇬', 'name': 'Nigeria', 'prevalence': 0.93},
      {'flag': '🇧🇩', 'name': 'Bangladesh', 'prevalence': 0.90},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.85},
    ],
    riskByGroup: {
      'children': 0.95,
      'elderly': 0.85,
      'adults': 0.70,
      'outdoors': 0.90,
    },
    habitatZones: [
      HabitatZone(lat: 5, lng: 20, regionName: 'W.Africa'),
      HabitatZone(lat: 12, lng: 77, regionName: 'India'),
      HabitatZone(lat: 23, lng: 113, regionName: 'S.China'),
      HabitatZone(lat: 4, lng: -52, regionName: 'Brazil'),
      HabitatZone(lat: 15, lng: -90, regionName: 'C.America'),
      HabitatZone(lat: 1, lng: 32, regionName: 'E.Africa'),
    ],
  ),

  AnimalModel(
    id: 'horsefly',
    name: 'Horsefly',
    scientificName: 'Tabanidae',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.medium,
    emoji: '🪰',
    frequencies: [
      HzFrequency(label: 'Primary repel', minHz: 15000, maxHz: 20000, effectLevel: 0.80),
      HzFrequency(label: 'Discomfort', minHz: 8000, maxHz: 12000, effectLevel: 0.50),
    ],
    activeMonths: [6, 7, 8],
    description:
        'Horseflies rely on visual and heat detection. Ultrasonic frequencies '
        'above 15 kHz disrupt their orientation and deter approach.',
    funFact: 'A horsefly bite can pierce thick animal skin with its scissor-like mouthparts.',
    countryFlags: ['🇪🇺', '🇷🇺', '🇺🇸', '🇦🇺'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.90},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.85},
      {'flag': '🇦🇺', 'name': 'Australia', 'prevalence': 0.82},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.70},
      {'flag': '🇨🇦', 'name': 'Canada', 'prevalence': 0.65},
    ],
    riskByGroup: {
      'children': 0.70,
      'elderly': 0.55,
      'adults': 0.65,
      'outdoors': 0.88,
    },
    habitatZones: [
      HabitatZone(lat: 50, lng: 10, regionName: 'C.Europe'),
      HabitatZone(lat: 55, lng: 60, regionName: 'W.Siberia'),
      HabitatZone(lat: 40, lng: -95, regionName: 'N.America'),
      HabitatZone(lat: -25, lng: 135, regionName: 'Australia'),
    ],
  ),

  AnimalModel(
    id: 'wasp',
    name: 'Wasp',
    scientificName: 'Vespidae',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.high,
    emoji: '🐝',
    frequencies: [
      HzFrequency(label: 'Primary repel', minHz: 19800, maxHz: 20000, effectLevel: 0.90),
      HzFrequency(label: 'Alert frequency', minHz: 300, maxHz: 500, effectLevel: 0.60),
    ],
    activeMonths: [5, 6, 7, 8, 9, 10],
    description:
        'Wasps communicate aggression via low-frequency vibration signals. '
        'High ultrasonic tones above 19 kHz can interfere with their navigation '
        'and colony communication.',
    funFact: 'Wasps can sting multiple times, unlike honeybees which die after one sting.',
    countryFlags: ['🇬🇧', '🇩🇪', '🇪🇸', '🇯🇵'],
    topCountries: [
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.88},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.85},
      {'flag': '🇯🇵', 'name': 'Japan', 'prevalence': 0.82},
      {'flag': '🇪🇸', 'name': 'Spain', 'prevalence': 0.78},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.75},
    ],
    riskByGroup: {
      'children': 0.92,
      'elderly': 0.88,
      'adults': 0.72,
      'outdoors': 0.85,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 48, lng: 12, regionName: 'Germany'),
      HabitatZone(lat: 40, lng: -4, regionName: 'Spain'),
      HabitatZone(lat: 36, lng: 138, regionName: 'Japan'),
      HabitatZone(lat: 40, lng: -75, regionName: 'E.USA'),
    ],
  ),

  AnimalModel(
    id: 'tick',
    name: 'Tick',
    scientificName: 'Ixodida',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.high,
    emoji: '🕷️',
    frequencies: [
      HzFrequency(label: 'Repel range', minHz: 16000, maxHz: 18000, effectLevel: 0.75),
    ],
    activeMonths: [4, 5, 6, 7, 8, 9],
    description:
        'Ticks are sensitive to vibrations in the 16–18 kHz range, which disrupt '
        'their host-seeking behavior (questing) on vegetation tips.',
    funFact: 'Ticks can survive up to a year without feeding by entering a dormant state.',
    countryFlags: ['🇩🇪', '🇷🇺', '🇦🇿', '🇹🇷', '🇸🇪'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.95},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.88},
      {'flag': '🇸🇪', 'name': 'Sweden', 'prevalence': 0.82},
      {'flag': '🇹🇷', 'name': 'Turkey', 'prevalence': 0.78},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.72},
    ],
    riskByGroup: {
      'children': 0.90,
      'elderly': 0.75,
      'adults': 0.65,
      'outdoors': 0.95,
    },
    habitatZones: [
      HabitatZone(lat: 52, lng: 13, regionName: 'Germany'),
      HabitatZone(lat: 56, lng: 38, regionName: 'C.Russia'),
      HabitatZone(lat: 40, lng: 47, regionName: 'Azerbaijan'),
      HabitatZone(lat: 39, lng: 35, regionName: 'Turkey'),
      HabitatZone(lat: 60, lng: 15, regionName: 'Sweden'),
    ],
  ),

  AnimalModel(
    id: 'ant',
    name: 'Ant',
    scientificName: 'Formicidae',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.low,
    emoji: '🐜',
    frequencies: [
      HzFrequency(label: 'Disrupt pheromone trails', minHz: 25000, maxHz: 30000, effectLevel: 0.65),
      HzFrequency(label: 'Colony disruption', minHz: 20000, maxHz: 25000, effectLevel: 0.50),
    ],
    activeMonths: [4, 5, 6, 7, 8, 9, 10],
    description:
        'Ultrasonic frequencies above 20 kHz can interfere with the vibrational '
        'signals ants use to coordinate foraging and nest defense.',
    funFact: 'Ants can carry objects 50 times their own body weight.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇧🇷', 'name': 'Brazil', 'prevalence': 0.95},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.90},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.88},
      {'flag': '🇮🇳', 'name': 'India', 'prevalence': 0.85},
      {'flag': '🇿🇦', 'name': 'South Africa', 'prevalence': 0.80},
    ],
    riskByGroup: {
      'children': 0.55,
      'elderly': 0.40,
      'adults': 0.30,
      'outdoors': 0.60,
    },
    habitatZones: [
      HabitatZone(lat: 48, lng: 10, regionName: 'C.Europe'),
      HabitatZone(lat: 35, lng: 105, regionName: 'China'),
      HabitatZone(lat: -15, lng: -48, regionName: 'Brazil'),
      HabitatZone(lat: 35, lng: -100, regionName: 'USA'),
      HabitatZone(lat: -28, lng: 24, regionName: 'S.Africa'),
    ],
  ),

  AnimalModel(
    id: 'cockroach',
    name: 'Cockroach',
    scientificName: 'Blattodea',
    category: AnimalCategory.insect,
    dangerLevel: DangerLevel.low,
    emoji: '🪳',
    frequencies: [
      HzFrequency(label: 'Primary repel', minHz: 22000, maxHz: 35000, effectLevel: 0.85),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Cockroaches are highly sensitive to ultrasound. Frequencies between '
        '22–35 kHz trigger escape behavior and long-term avoidance of treated areas.',
    funFact: 'Cockroaches have been around for over 300 million years, predating the dinosaurs.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇧🇩', 'name': 'Bangladesh', 'prevalence': 0.95},
      {'flag': '🇳🇬', 'name': 'Nigeria', 'prevalence': 0.92},
      {'flag': '🇲🇽', 'name': 'Mexico', 'prevalence': 0.88},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.85},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.60},
    ],
    riskByGroup: {
      'children': 0.65,
      'elderly': 0.60,
      'adults': 0.45,
      'outdoors': 0.35,
    },
    habitatZones: [
      HabitatZone(lat: 23, lng: 88, regionName: 'Bangladesh'),
      HabitatZone(lat: 6, lng: 2, regionName: 'Nigeria'),
      HabitatZone(lat: 19, lng: -99, regionName: 'Mexico'),
      HabitatZone(lat: 31, lng: 121, regionName: 'Shanghai'),
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
    ],
  ),

  // ── REPTILES ─────────────────────────────────────────────────────────────
  AnimalModel(
    id: 'common-viper',
    name: 'Common Viper',
    scientificName: 'Vipera berus',
    category: AnimalCategory.reptile,
    dangerLevel: DangerLevel.high,
    emoji: '🐍',
    frequencies: [
      HzFrequency(label: 'Ground vibration sensitivity', minHz: 200, maxHz: 600, effectLevel: 0.90),
      HzFrequency(label: 'Flee trigger', minHz: 800, maxHz: 1200, effectLevel: 0.70),
    ],
    activeMonths: [4, 5, 6, 7, 8, 9],
    description:
        'Snakes detect ground-borne vibrations through their jawbones. Low-frequency '
        'ground vibrations (200–600 Hz) cause them to retreat rapidly. Stomping the '
        'ground has the same effect.',
    funFact: 'Vipers are the only venomous snake native to most of Europe.',
    countryFlags: ['🇦🇿', '🇹🇷', '🇷🇺', '🇩🇪', '🇸🇪'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.92},
      {'flag': '🇸🇪', 'name': 'Sweden', 'prevalence': 0.85},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.80},
      {'flag': '🇹🇷', 'name': 'Turkey', 'prevalence': 0.78},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.72},
    ],
    riskByGroup: {
      'children': 0.88,
      'elderly': 0.80,
      'adults': 0.60,
      'outdoors': 0.92,
    },
    habitatZones: [
      HabitatZone(lat: 41, lng: 47, regionName: 'Azerbaijan'),
      HabitatZone(lat: 39, lng: 35, regionName: 'Turkey'),
      HabitatZone(lat: 56, lng: 40, regionName: 'Russia'),
      HabitatZone(lat: 48, lng: 13, regionName: 'Austria'),
      HabitatZone(lat: 57, lng: 15, regionName: 'Sweden'),
    ],
  ),

  AnimalModel(
    id: 'grass-snake',
    name: 'Grass Snake',
    scientificName: 'Natrix natrix',
    category: AnimalCategory.reptile,
    dangerLevel: DangerLevel.low,
    emoji: '🐍',
    frequencies: [
      HzFrequency(label: 'Deterrent vibration', minHz: 300, maxHz: 700, effectLevel: 0.75),
    ],
    activeMonths: [4, 5, 6, 7, 8, 9],
    description:
        'The grass snake is a non-venomous species that relies on vibration detection '
        'for predator awareness. Ground frequencies of 300–700 Hz prompt it to flee.',
    funFact: 'Grass snakes play dead (thanatosis) when threatened, releasing a foul odor.',
    countryFlags: ['🇬🇧', '🇩🇪', '🇵🇱', '🇦🇿', '🇺🇦'],
    topCountries: [
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.88},
      {'flag': '🇵🇱', 'name': 'Poland', 'prevalence': 0.85},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.78},
      {'flag': '🇺🇦', 'name': 'Ukraine', 'prevalence': 0.75},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.65},
    ],
    riskByGroup: {
      'children': 0.40,
      'elderly': 0.30,
      'adults': 0.20,
      'outdoors': 0.45,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 52, lng: 13, regionName: 'Germany'),
      HabitatZone(lat: 52, lng: 20, regionName: 'Poland'),
      HabitatZone(lat: 40, lng: 49, regionName: 'Azerbaijan'),
      HabitatZone(lat: 49, lng: 32, regionName: 'Ukraine'),
    ],
  ),

  AnimalModel(
    id: 'smooth-snake',
    name: 'Smooth Snake',
    scientificName: 'Coronella austriaca',
    category: AnimalCategory.reptile,
    dangerLevel: DangerLevel.low,
    emoji: '🐍',
    frequencies: [
      HzFrequency(label: 'Deterrent vibration', minHz: 250, maxHz: 600, effectLevel: 0.70),
    ],
    activeMonths: [5, 6, 7, 8, 9],
    description:
        'The smooth snake is a rare, harmless species found in heathland. It detects '
        'danger through ground vibrations and will quickly retreat from low-frequency tones.',
    funFact: 'The smooth snake is one of the rarest reptiles in Central Europe.',
    countryFlags: ['🇩🇪', '🇫🇷', '🇮🇹', '🇦🇹'],
    topCountries: [
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.82},
      {'flag': '🇫🇷', 'name': 'France', 'prevalence': 0.78},
      {'flag': '🇮🇹', 'name': 'Italy', 'prevalence': 0.72},
      {'flag': '🇦🇹', 'name': 'Austria', 'prevalence': 0.68},
    ],
    riskByGroup: {
      'children': 0.35,
      'elderly': 0.25,
      'adults': 0.15,
      'outdoors': 0.40,
    },
    habitatZones: [
      HabitatZone(lat: 49, lng: 9, regionName: 'S.Germany'),
      HabitatZone(lat: 44, lng: 5, regionName: 'S.France'),
      HabitatZone(lat: 43, lng: 12, regionName: 'C.Italy'),
      HabitatZone(lat: 47, lng: 14, regionName: 'Austria'),
    ],
  ),

  // ── CANINES ──────────────────────────────────────────────────────────────
  AnimalModel(
    id: 'domestic-dog',
    name: 'Domestic Dog',
    scientificName: 'Canis lupus familiaris',
    category: AnimalCategory.canine,
    dangerLevel: DangerLevel.medium,
    emoji: '🐕',
    frequencies: [
      HzFrequency(label: 'Hearing range upper', minHz: 40000, maxHz: 65000, effectLevel: 0.60),
      HzFrequency(label: 'Discomfort', minHz: 25000, maxHz: 30000, effectLevel: 0.85),
      HzFrequency(label: 'Deterrent ultrasonic', minHz: 20000, maxHz: 25000, effectLevel: 0.75),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Dogs hear up to 65 kHz, far beyond human range. Frequencies between '
        '25–30 kHz cause significant discomfort and can be used to deter aggressive '
        'animals without causing lasting harm.',
    funFact: 'Dogs can hear sounds from up to four times the distance of human ears.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.95},
      {'flag': '🇧🇷', 'name': 'Brazil', 'prevalence': 0.92},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.88},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.85},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.82},
    ],
    riskByGroup: {
      'children': 0.88,
      'elderly': 0.75,
      'adults': 0.55,
      'outdoors': 0.70,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 40, lng: -74, regionName: 'USA'),
      HabitatZone(lat: 35, lng: 105, regionName: 'China'),
      HabitatZone(lat: -23, lng: -43, regionName: 'Brazil'),
      HabitatZone(lat: 55, lng: 37, regionName: 'Russia'),
    ],
  ),

  AnimalModel(
    id: 'wolf',
    name: 'Wolf',
    scientificName: 'Canis lupus',
    category: AnimalCategory.canine,
    dangerLevel: DangerLevel.high,
    emoji: '🐺',
    frequencies: [
      HzFrequency(label: 'Discomfort', minHz: 25000, maxHz: 35000, effectLevel: 0.80),
      HzFrequency(label: 'Deterrent', minHz: 20000, maxHz: 25000, effectLevel: 0.70),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Wolves have acute hearing and are sensitive to ultrasonic frequencies. '
        'Tones in the 25–35 kHz range cause discomfort and can disrupt pack coordination.',
    funFact: "A wolf pack's territory can range from 50 to over 1,000 square miles.",
    countryFlags: ['🇷🇺', '🇺🇸', '🇵🇱', '🇨🇦', '🇲🇳'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.95},
      {'flag': '🇨🇦', 'name': 'Canada', 'prevalence': 0.90},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.82},
      {'flag': '🇵🇱', 'name': 'Poland', 'prevalence': 0.75},
      {'flag': '🇲🇳', 'name': 'Mongolia', 'prevalence': 0.72},
    ],
    riskByGroup: {
      'children': 0.95,
      'elderly': 0.88,
      'adults': 0.72,
      'outdoors': 0.98,
    },
    habitatZones: [
      HabitatZone(lat: 60, lng: 50, regionName: 'Russia'),
      HabitatZone(lat: 48, lng: -110, regionName: 'USA'),
      HabitatZone(lat: 52, lng: 20, regionName: 'Poland'),
      HabitatZone(lat: 60, lng: -95, regionName: 'Canada'),
      HabitatZone(lat: 47, lng: 105, regionName: 'Mongolia'),
    ],
  ),

  AnimalModel(
    id: 'jackal',
    name: 'Jackal',
    scientificName: 'Canis aureus',
    category: AnimalCategory.canine,
    dangerLevel: DangerLevel.medium,
    emoji: '🐕',
    frequencies: [
      HzFrequency(label: 'Deterrent', minHz: 22000, maxHz: 28000, effectLevel: 0.75),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Jackals are opportunistic predators with sensitive hearing. Frequencies in '
        'the 22–28 kHz range deter approach and can discourage den establishment near campsites.',
    funFact: 'Jackals are monogamous and typically mate for life.',
    countryFlags: ['🇦🇿', '🇹🇷', '🇮🇷', '🇮🇳', '🇪🇹'],
    topCountries: [
      {'flag': '🇮🇳', 'name': 'India', 'prevalence': 0.90},
      {'flag': '🇪🇹', 'name': 'Ethiopia', 'prevalence': 0.88},
      {'flag': '🇮🇷', 'name': 'Iran', 'prevalence': 0.82},
      {'flag': '🇹🇷', 'name': 'Turkey', 'prevalence': 0.78},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.72},
    ],
    riskByGroup: {
      'children': 0.78,
      'elderly': 0.65,
      'adults': 0.50,
      'outdoors': 0.82,
    },
    habitatZones: [
      HabitatZone(lat: 39, lng: 47, regionName: 'Azerbaijan'),
      HabitatZone(lat: 37, lng: 35, regionName: 'Turkey'),
      HabitatZone(lat: 32, lng: 53, regionName: 'Iran'),
      HabitatZone(lat: 20, lng: 78, regionName: 'India'),
      HabitatZone(lat: 9, lng: 40, regionName: 'Ethiopia'),
    ],
  ),

  AnimalModel(
    id: 'fox',
    name: 'Fox',
    scientificName: 'Vulpes vulpes',
    category: AnimalCategory.canine,
    dangerLevel: DangerLevel.low,
    emoji: '🦊',
    frequencies: [
      HzFrequency(label: 'Discomfort', minHz: 20000, maxHz: 30000, effectLevel: 0.70),
      HzFrequency(label: 'Upper hearing', minHz: 60000, maxHz: 65000, effectLevel: 0.50),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Foxes are highly adaptable and cautious. Ultrasonic deterrents in the '
        '20–30 kHz range are effective at keeping them away from camps and food stores.',
    funFact: "Foxes use the Earth's magnetic field to judge distance when hunting.",
    countryFlags: ['🇬🇧', '🇩🇪', '🇷🇺', '🇨🇳', '🇺🇸'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.92},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.88},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.82},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.78},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.75},
    ],
    riskByGroup: {
      'children': 0.55,
      'elderly': 0.45,
      'adults': 0.30,
      'outdoors': 0.60,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 51, lng: 10, regionName: 'Germany'),
      HabitatZone(lat: 55, lng: 38, regionName: 'Russia'),
      HabitatZone(lat: 40, lng: 116, regionName: 'N.China'),
      HabitatZone(lat: 44, lng: -80, regionName: 'N.USA'),
    ],
  ),

  AnimalModel(
    id: 'domestic-cat',
    name: 'Domestic Cat',
    scientificName: 'Felis catus',
    category: AnimalCategory.feline,
    dangerLevel: DangerLevel.low,
    emoji: '🐈',
    frequencies: [
      HzFrequency(label: 'Upper hearing', minHz: 60000, maxHz: 65000, effectLevel: 0.60),
      HzFrequency(label: 'Discomfort', minHz: 25000, maxHz: 30000, effectLevel: 0.80),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Cats can hear up to 65 kHz. Frequencies in the 25–30 kHz range cause '
        'discomfort without harm, making them effective for deterring cats from specific areas.',
    funFact: 'Cats can rotate their ears 180 degrees to pinpoint sound sources.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.95},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.90},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.85},
      {'flag': '🇫🇷', 'name': 'France', 'prevalence': 0.82},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.80},
    ],
    riskByGroup: {
      'children': 0.50,
      'elderly': 0.45,
      'adults': 0.25,
      'outdoors': 0.35,
    },
    habitatZones: [
      HabitatZone(lat: 48, lng: 2, regionName: 'France'),
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 35, lng: 105, regionName: 'China'),
      HabitatZone(lat: 40, lng: -74, regionName: 'USA'),
      HabitatZone(lat: -33, lng: -70, regionName: 'Chile'),
    ],
  ),

  // ── MAMMALS / WILDLIFE ───────────────────────────────────────────────────
  AnimalModel(
    id: 'wild-boar',
    name: 'Wild Boar',
    scientificName: 'Sus scrofa',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.high,
    emoji: '🐗',
    frequencies: [
      HzFrequency(label: 'Deterrent', minHz: 15000, maxHz: 20000, effectLevel: 0.75),
      HzFrequency(label: 'Alarm', minHz: 500, maxHz: 800, effectLevel: 0.70),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Wild boars are powerful and unpredictable. A combination of high-frequency '
        'ultrasonic tones and mimicked alarm calls can effectively deter them from '
        'approaching campsites.',
    funFact: 'Wild boars can run at speeds up to 40 km/h despite their stocky build.',
    countryFlags: ['🇩🇪', '🇹🇷', '🇦🇿', '🇷🇺', '🇨🇳'],
    topCountries: [
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.92},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.88},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.85},
      {'flag': '🇹🇷', 'name': 'Turkey', 'prevalence': 0.80},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.75},
    ],
    riskByGroup: {
      'children': 0.90,
      'elderly': 0.82,
      'adults': 0.68,
      'outdoors': 0.95,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 10, regionName: 'Germany'),
      HabitatZone(lat: 39, lng: 35, regionName: 'Turkey'),
      HabitatZone(lat: 40, lng: 47, regionName: 'Azerbaijan'),
      HabitatZone(lat: 52, lng: 40, regionName: 'Russia'),
      HabitatZone(lat: 28, lng: 112, regionName: 'C.China'),
    ],
  ),

  AnimalModel(
    id: 'bear',
    name: 'Bear',
    scientificName: 'Ursus arctos',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.high,
    emoji: '🐻',
    frequencies: [
      HzFrequency(label: 'Deterrent', minHz: 18000, maxHz: 22000, effectLevel: 0.65),
      HzFrequency(label: 'Discomfort', minHz: 5000, maxHz: 10000, effectLevel: 0.60),
    ],
    activeMonths: [3, 4, 5, 6, 7, 8, 9, 10, 11],
    description:
        'Brown bears have excellent hearing. While not fully deterred by sound alone, '
        'ultrasonic frequencies combined with other deterrents create an effective '
        'barrier. Always follow official bear safety guidelines.',
    funFact: 'Bears have a sense of smell that is seven times stronger than a bloodhound.',
    countryFlags: ['🇷🇺', '🇺🇸', '🇫🇮', '🇨🇦', '🇯🇵'],
    topCountries: [
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.98},
      {'flag': '🇨🇦', 'name': 'Canada', 'prevalence': 0.90},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.85},
      {'flag': '🇫🇮', 'name': 'Finland', 'prevalence': 0.78},
      {'flag': '🇯🇵', 'name': 'Japan', 'prevalence': 0.70},
    ],
    riskByGroup: {
      'children': 0.98,
      'elderly': 0.92,
      'adults': 0.78,
      'outdoors': 0.99,
    },
    habitatZones: [
      HabitatZone(lat: 60, lng: 60, regionName: 'W.Siberia'),
      HabitatZone(lat: 58, lng: -125, regionName: 'Canada'),
      HabitatZone(lat: 63, lng: 26, regionName: 'Finland'),
      HabitatZone(lat: 47, lng: -121, regionName: 'USA-NW'),
      HabitatZone(lat: 43, lng: 142, regionName: 'Hokkaido'),
    ],
  ),

  AnimalModel(
    id: 'deer',
    name: 'Deer',
    scientificName: 'Cervus elaphus',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.low,
    emoji: '🦌',
    frequencies: [
      HzFrequency(label: 'Alert trigger', minHz: 8000, maxHz: 12000, effectLevel: 0.70),
      HzFrequency(label: 'Flee', minHz: 15000, maxHz: 20000, effectLevel: 0.80),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Deer are highly alert to unusual sounds. Frequencies in the 8–12 kHz range '
        'trigger alertness, while 15–20 kHz causes them to flee — useful for '
        'protecting crops and garden areas.',
    funFact: 'Deer can jump over 3 meters high and 9 meters in a single bound.',
    countryFlags: ['🇩🇪', '🇵🇱', '🇷🇺', '🇺🇸', '🇦🇿'],
    topCountries: [
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.92},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.88},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.82},
      {'flag': '🇵🇱', 'name': 'Poland', 'prevalence': 0.78},
      {'flag': '🇦🇿', 'name': 'Azerbaijan', 'prevalence': 0.65},
    ],
    riskByGroup: {
      'children': 0.45,
      'elderly': 0.38,
      'adults': 0.28,
      'outdoors': 0.52,
    },
    habitatZones: [
      HabitatZone(lat: 50, lng: 10, regionName: 'C.Europe'),
      HabitatZone(lat: 52, lng: 20, regionName: 'Poland'),
      HabitatZone(lat: 55, lng: 40, regionName: 'C.Russia'),
      HabitatZone(lat: 44, lng: -80, regionName: 'USA'),
      HabitatZone(lat: 41, lng: 46, regionName: 'Azerbaijan'),
    ],
  ),

  AnimalModel(
    id: 'rat',
    name: 'Rat',
    scientificName: 'Rattus norvegicus',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.medium,
    emoji: '🐀',
    frequencies: [
      HzFrequency(label: 'Primary repel', minHz: 18000, maxHz: 22000, effectLevel: 0.90),
      HzFrequency(label: 'Discomfort', minHz: 15000, maxHz: 18000, effectLevel: 0.70),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Rats are highly sensitive to ultrasound and use it for communication. '
        'Frequencies in the 18–22 kHz range cause significant distress and lead '
        'to long-term avoidance of treated areas.',
    funFact: 'Rats communicate extensively using ultrasonic frequencies above 20 kHz.',
    countryFlags: ['🌍', '🌎', '🌏'],
    topCountries: [
      {'flag': '🇮🇳', 'name': 'India', 'prevalence': 0.95},
      {'flag': '🇨🇳', 'name': 'China', 'prevalence': 0.92},
      {'flag': '🇧🇷', 'name': 'Brazil', 'prevalence': 0.88},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.82},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.78},
    ],
    riskByGroup: {
      'children': 0.72,
      'elderly': 0.65,
      'adults': 0.50,
      'outdoors': 0.55,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 23, lng: 88, regionName: 'India'),
      HabitatZone(lat: 31, lng: 121, regionName: 'China'),
      HabitatZone(lat: 40, lng: -74, regionName: 'USA'),
      HabitatZone(lat: -23, lng: -43, regionName: 'Brazil'),
    ],
  ),

  AnimalModel(
    id: 'crow',
    name: 'Crow',
    scientificName: 'Corvus corone',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.low,
    emoji: '🐦',
    frequencies: [
      HzFrequency(label: 'Distress mimicry', minHz: 1000, maxHz: 3000, effectLevel: 0.80),
      HzFrequency(label: 'Ultrasonic', minHz: 15000, maxHz: 20000, effectLevel: 0.55),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Crows are highly intelligent and quickly adapt to threats. Playing distress '
        'calls in the 1–3 kHz range is most effective. They can recognize and '
        'remember specific alarm patterns.',
    funFact: 'Crows can recognize and remember human faces for years.',
    countryFlags: ['🇬🇧', '🇩🇪', '🇷🇺', '🇯🇵', '🇺🇸'],
    topCountries: [
      {'flag': '🇯🇵', 'name': 'Japan', 'prevalence': 0.92},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.88},
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.82},
      {'flag': '🇺🇸', 'name': 'USA', 'prevalence': 0.78},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.75},
    ],
    riskByGroup: {
      'children': 0.40,
      'elderly': 0.35,
      'adults': 0.25,
      'outdoors': 0.45,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 51, lng: 10, regionName: 'Germany'),
      HabitatZone(lat: 55, lng: 37, regionName: 'Russia'),
      HabitatZone(lat: 35, lng: 136, regionName: 'Japan'),
      HabitatZone(lat: 40, lng: -74, regionName: 'USA'),
    ],
  ),

  AnimalModel(
    id: 'mole',
    name: 'Mole',
    scientificName: 'Talpa europaea',
    category: AnimalCategory.mammal,
    dangerLevel: DangerLevel.low,
    emoji: '🦔',
    frequencies: [
      HzFrequency(label: 'Ground vibration', minHz: 400, maxHz: 800, effectLevel: 0.85),
      HzFrequency(label: 'Ultrasonic', minHz: 20000, maxHz: 25000, effectLevel: 0.70),
    ],
    activeMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    description:
        'Moles are highly sensitive to ground vibrations, which they use to detect '
        'prey. Ground vibrations of 400–800 Hz disrupt tunneling activity and encourage '
        'them to relocate away from the source.',
    funFact: 'A mole can dig up to 20 meters of tunnel per day.',
    countryFlags: ['🇬🇧', '🇩🇪', '🇫🇷', '🇷🇺', '🇹🇷'],
    topCountries: [
      {'flag': '🇩🇪', 'name': 'Germany', 'prevalence': 0.90},
      {'flag': '🇫🇷', 'name': 'France', 'prevalence': 0.88},
      {'flag': '🇬🇧', 'name': 'UK', 'prevalence': 0.85},
      {'flag': '🇷🇺', 'name': 'Russia', 'prevalence': 0.80},
      {'flag': '🇹🇷', 'name': 'Turkey', 'prevalence': 0.70},
    ],
    riskByGroup: {
      'children': 0.20,
      'elderly': 0.15,
      'adults': 0.10,
      'outdoors': 0.25,
    },
    habitatZones: [
      HabitatZone(lat: 51, lng: 0, regionName: 'UK'),
      HabitatZone(lat: 51, lng: 10, regionName: 'Germany'),
      HabitatZone(lat: 47, lng: 2, regionName: 'France'),
      HabitatZone(lat: 55, lng: 37, regionName: 'Russia'),
      HabitatZone(lat: 39, lng: 35, regionName: 'Turkey'),
    ],
  ),
];
