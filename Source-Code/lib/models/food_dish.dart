enum DishCategory {
  breakfast('Breakfast'),
  lunch('Lunch'),
  snacks('Snacks'),
  desserts('Desserts');

  const DishCategory(this.label);

  final String label;
}

class FoodDish {
  const FoodDish({
    required this.id,
    required this.name,
    required this.country,
    required this.region,
    required this.city,
    required this.description,
    required this.imageUrl,
    required this.emoji,
    required this.category,
    required this.ingredients,
    required this.culturalNote,
  });

  final String id;
  final String name;
  final String country;
  final String region;
  final String city;
  final String description;
  final String imageUrl;
  final String emoji;
  final DishCategory category;
  final List<String> ingredients;
  final String culturalNote;

  String get origin => '$city, $region, $country';
}

class FoodCity {
  const FoodCity({required this.name, required this.dishes});

  final String name;
  final List<FoodDish> dishes;
}

class FoodRegion {
  const FoodRegion({
    required this.name,
    required this.emoji,
    required this.cities,
    required this.culturalNote,
    this.isUnionTerritory = false,
  });

  final String name;
  final String emoji;
  final List<FoodCity> cities;
  final String culturalNote;
  final bool isUnionTerritory;
}

class FoodCountry {
  const FoodCountry({
    required this.name,
    required this.emoji,
    required this.description,
    required this.regions,
  });

  final String name;
  final String emoji;
  final String description;
  final List<FoodRegion> regions;
}
