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
  });

  final String id;
  final String name;
  final String country;
  final String region;
  final String city;
  final String description;
  final String imageUrl;
  final String emoji;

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
    this.isUnionTerritory = false,
  });

  final String name;
  final String emoji;
  final List<FoodCity> cities;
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
