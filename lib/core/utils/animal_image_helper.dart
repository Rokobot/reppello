abstract final class AnimalImageHelper {
  static String? assetPath(String animalId) {
    const map = <String, String>{
      'mosquito': 'assets/animals/mosquite_image.png',
      'horsefly': 'assets/animals/horsefly_image.png',
      'wasp': 'assets/animals/wasp_image.png',
      'tick': 'assets/animals/spider_image.png',
      'ant': 'assets/animals/ant_image.png',
      'cockroach': 'assets/animals/cockroach_image.png',
      'common-viper': 'assets/animals/common_viper_image.png',
      'grass-snake': 'assets/animals/grass_snake.png',
      'smooth-snake': 'assets/animals/smooth_snake_image.png',
      'domestic-dog': 'assets/animals/dog_image.png',
      'wolf': 'assets/animals/wolf_image.png',
      'jackal': 'assets/animals/jackal_image.png',
      'fox': 'assets/animals/fox_image.png',
      'domestic-cat': 'assets/animals/cat_image.png',
      'wild-boar': 'assets/animals/wild_boar_image.png',
      'bear': 'assets/animals/bear_image.png',
      'rat': 'assets/animals/rat_image.png',
      'crow': 'assets/animals/crow_image.png',
      'mole': 'assets/animals/mole_image.png',
    };
    return map[animalId];
  }
}
