import 'dart:math' as math;
import 'package:flutter/material.dart';


class AnimalPlaceholder extends StatelessWidget {
  final String emoji;
  final double size;
  final BorderRadius? borderRadius; // kept for API compat, ignored
  final int seed;
  final String? animalId;

  static const Map<String, String> _images = {
    'domestic-dog': 'assets/animals/dog_image.png',
    'ant': 'assets/animals/ant_image.png',
    'common-viper': 'assets/animals/common_viper_image.png',
    'horsefly': 'assets/animals/horsefly_image.png',
    'mosquito': 'assets/animals/mosquite_image.png',
    'tick': 'assets/animals/spider_image.png',
    'wasp': 'assets/animals/wasp_image.png',
    'smooth-snake': 'assets/animals/smooth_snake_image.png',
    'wild-boar': 'assets/animals/wild_boar_image.png',
    'wolf': 'assets/animals/wolf_image.png',
    'jackal': 'assets/animals/jackal_image.png',
    'fox': 'assets/animals/fox_image.png',
    'cockroach': 'assets/animals/cockroach_image.png',
    'domestic-cat': 'assets/animals/cat_image.png',
    'bear': 'assets/animals/bear_image.png',
    'deer': 'assets/animals/deer_image.png',
    'rat': 'assets/animals/rat_image.png',
    'crow': 'assets/animals/crow_image.png',
  };

  const AnimalPlaceholder({
    required this.emoji,
    this.size = 80,
    this.borderRadius,
    this.seed = 0,
    this.animalId,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final dim = math.min(constraints.maxWidth, constraints.maxHeight);
      final imagePath = _images[animalId];
      return Center(
        child: SizedBox(
          width: dim,
          height: dim,
          child: ClipRect(
            child: Center(
              child: Transform.scale(
                scale: 1.6,
                child: imagePath != null
                    ? Image.asset(
                        imagePath,
                        width: dim,
                        height: dim,
                        fit: BoxFit.contain,
                      )
                    : Text(
                        emoji,
                        style: TextStyle(fontSize: size * 0.65),
                        textAlign: TextAlign.center,
                      ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
