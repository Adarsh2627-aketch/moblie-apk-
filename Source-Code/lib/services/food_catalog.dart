import '../models/food_dish.dart';

const _foodPhotos = [
  'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1000&q=85',
];

const _dessertNames = {
  'Bebinca',
  'Khaja',
  'Thekua',
  'Mysore Pak',
  'Chhena poda',
  'Jigarthanda',
  'Bal mithai',
};

const _snackNames = {
  'Dhokla',
  'Bafauri',
  'Dhuska',
  'Thekua',
  'Vada pav',
  'Misal pav',
  'Singju',
  'Momos',
  'Kathi roll',
  'Supplì',
  'Arancini',
  'Takoyaki',
  'Tlayuda',
  'Tacos al pastor',
  'Sarva pindi',
  'Chhena poda',
};

const _breakfastNames = {
  'Pesarattu',
  'Chila',
  'Bajra khichdi',
  'Siddu',
  'Poha jalebi',
  'Masala dosa',
  'Appam and stew',
  'Idli sambar',
  'Chole bhature',
  'Amritsari kulcha',
};

const _signatureIngredients = <String, List<String>>{
  'Hyderabadi biryani': [
    'Basmati rice',
    'Meat or vegetables',
    'Yogurt',
    'Saffron',
    'Whole spices',
  ],
  'Masala dosa': ['Rice', 'Urad dal', 'Potato', 'Mustard seeds', 'Chutney'],
  'Vada pav': ['Potato', 'Gram flour', 'Pav bread', 'Garlic chutney', 'Chili'],
  'Momos': ['Flour wrappers', 'Vegetable or meat filling', 'Ginger', 'Garlic'],
  'Edomae sushi': ['Seasoned rice', 'Fresh seafood', 'Rice vinegar', 'Nori'],
  'Tacos al pastor': ['Pork', 'Achiote chili', 'Pineapple', 'Corn tortillas'],
  'Bebinca': ['Eggs', 'Coconut milk', 'Sugar', 'Ghee'],
  'Jigarthanda': ['Milk', 'Almond gum', 'Sarsaparilla syrup', 'Ice cream'],
  'Bal mithai': ['Khoya', 'Sugar', 'Poppy seeds'],
  'Carbonara': ['Pasta', 'Eggs', 'Pecorino cheese', 'Black pepper'],
  'Supplì': ['Rice', 'Tomato', 'Mozzarella', 'Breadcrumbs'],
  'Arancini': ['Rice', 'Mozzarella', 'Breadcrumbs', 'Regional filling'],
  'Pasta alla Norma': ['Pasta', 'Tomato', 'Aubergine', 'Basil', 'Ricotta'],
  'Monjayaki': ['Cabbage', 'Flour', 'Dashi', 'Savory toppings'],
  'Takoyaki': ['Octopus', 'Wheat batter', 'Dashi', 'Green onion'],
  'Okonomiyaki': ['Cabbage', 'Flour', 'Egg', 'Savory toppings'],
  'Tlayuda': ['Corn tortilla', 'Beans', 'Cheese', 'Vegetables'],
  'Mole negro': ['Chilies', 'Spices', 'Nuts or seeds', 'Chocolate'],
  'Birria': ['Meat', 'Dried chilies', 'Tomato', 'Spices'],
  'Dhokla': ['Gram flour', 'Fermented batter', 'Mustard seeds', 'Curry leaves'],
};

const _indiaCulture = <String, String>{
  'Andhra Pradesh': 'Rice, tamarind, and generous chili heat are hallmarks of Andhra cooking.',
  'Arunachal Pradesh': 'Many communities draw on Himalayan ingredients, local greens, bamboo shoots, and warming broths.',
  'Assam': 'Rice, freshwater fish, herbs, and gently sour tenga preparations shape Assamese meals.',
  'Bihar': 'Sattu, wheat, and smoky chokha reflect a hearty food culture rooted in local grains.',
  'Chhattisgarh': 'Rice and forest produce are central, with many traditional foods steamed or simply seasoned.',
  'Goa': 'Coastal seafood, coconut, kokum, and vinegar reflect a distinctive Konkan and Portuguese-influenced food history.',
  'Gujarat': 'Vegetarian thalis balance sweet, sour, and savory flavors with seasonal vegetables and grains.',
  'Haryana': 'Wheat, millet, dairy, and filling farm-style meals are common in Haryanvi food traditions.',
  'Himachal Pradesh': 'Mountain cooking favors local grains, lentils, yogurt, and nourishing dishes suited to cool weather.',
  'Jharkhand': 'Rice, forest greens, and locally gathered ingredients feature in many community food traditions.',
  'Karnataka': 'Deccan, coastal, and Malnad influences meet in a cuisine of rice, ragi, lentils, and bold spice blends.',
  'Kerala': 'Coconut, rice, seafood, and aromatic spices anchor Kerala’s coastal cooking and festive sadya meals.',
  'Madhya Pradesh': 'Central Indian food blends grain-based home cooking with distinctive street-food traditions.',
  'Maharashtra': 'Coastal seafood, plateau grains, and lively urban snacks give Maharashtra a varied food identity.',
  'Manipur': 'Rice, seasonal greens, herbs, and fermented fish such as ngari bring depth to Manipuri dishes.',
  'Meghalaya': 'Khasi, Garo, and Jaintia traditions include rice, smoked meats, sesame, and local greens.',
  'Mizoram': 'Rice, boiled vegetables, bamboo shoots, and fresh herbs keep many Mizo meals simple and aromatic.',
  'Nagaland': 'Smoked meats, fermented foods, bamboo shoots, and Naga chilies are central to many local cuisines.',
  'Odisha': 'Rice, lentils, coastal ingredients, and temple food traditions shape Odisha’s regional table.',
  'Punjab': 'Wheat breads, dairy, tandoor cooking, and mustard greens are celebrated across Punjabi food culture.',
  'Rajasthan': 'Arid landscapes inspired preserved beans, grains, and spice-rich dishes that travel and store well.',
  'Sikkim': 'Lepcha, Bhutia, and Nepali influences meet in Himalayan staples such as dumplings and fermented greens.',
  'Tamil Nadu': 'Rice, lentils, tamarind, and temple-linked food traditions feature in everyday Tamil cooking.',
  'Telangana': 'Deccan ingredients and bold chili flavors meet the rice dishes and historic cuisine of Hyderabad.',
  'Tripura': 'Rice, herbs, bamboo shoots, and fermented fish flavors are part of Tripuri food heritage.',
  'Uttar Pradesh': 'Awadhi slow cooking, kebabs, breads, and regional sweets are prominent in Uttar Pradesh.',
  'Uttarakhand': 'Mountain grains, leafy greens, lentils, and seasonal produce shape Uttarakhandi home cooking.',
  'West Bengal': 'Rice, freshwater fish, mustard, and a celebrated sweets tradition define much of Bengali cuisine.',
  'Andaman and Nicobar Islands': 'Island cooking centers on fresh seafood, coconut, and ingredients from coastal communities.',
  'Chandigarh': 'Punjabi and Haryanvi home cooking blends with a diverse modern city food scene.',
  'Dadra and Nagar Haveli and Daman and Diu': 'Coastal, Gujarati, and Adivasi traditions come together across this union territory.',
  'Delhi': 'Mughlai, Punjabi, and regional street-food traditions meet in Delhi’s layered food culture.',
  'Jammu and Kashmir': 'Wazwan, fragrant rice, warming spices, and seasonal produce are important in Kashmiri food traditions.',
  'Ladakh': 'High-altitude cooking uses barley, apricots, preserved foods, and warming soups.',
  'Lakshadweep': 'Coconut, tuna, and Malabar-linked coastal flavors are common across the islands.',
  'Puducherry': 'Tamil coastal traditions blend with a distinctive French-influenced culinary history.',
};

class FoodCatalog {
  FoodCatalog._();

  static final List<FoodCountry> countries = _buildCountries();

  static final List<FoodDish> allDishes = List.unmodifiable(
    countries.expand(
      (country) => country.regions.expand(
        (region) => region.cities.expand((city) => city.dishes),
      ),
    ),
  );

  static final List<FoodDish> popularDishes = List.unmodifiable(
    [
      'Hyderabadi biryani',
      'Masala dosa',
      'Vada pav',
      'Momos',
      'Edomae sushi',
      'Tacos al pastor',
    ].map(
      (name) => allDishes.firstWhere((dish) => dish.name == name),
    ),
  );

  static List<FoodCountry> _buildCountries() => [
        FoodCountry(
          name: 'India',
          emoji: '🇮🇳',
          description: '28 states and 8 union territories',
          regions: _indianStates,
        ),
        FoodCountry(
          name: 'Italy',
          emoji: '🇮🇹',
          description: 'Regional pastas, breads, and desserts',
          regions: [
            _internationalRegion('Italy', 'Lazio', '🍝', [
              _internationalCity(
                'Italy',
                'Lazio',
                'Rome',
                'Carbonara',
                'A Roman pasta classic with eggs, pecorino, black pepper, and guanciale.',
                '🍝',
              ),
              _internationalCity(
                'Italy',
                'Lazio',
                'Rome',
                'Supplì',
                'Crisp rice croquettes with a molten mozzarella center.',
                '🍘',
              ),
            ]),
            _internationalRegion('Italy', 'Sicily', '🍋', [
              _internationalCity(
                'Italy',
                'Sicily',
                'Palermo',
                'Arancini',
                'Golden fried rice balls filled with savory Sicilian ingredients.',
                '🍙',
              ),
              _internationalCity(
                'Italy',
                'Sicily',
                'Catania',
                'Pasta alla Norma',
                'Pasta with tomato, fried aubergine, basil, and ricotta salata.',
                '🍆',
              ),
            ]),
          ],
        ),
        FoodCountry(
          name: 'Japan',
          emoji: '🇯🇵',
          description: 'Seasonal ingredients and regional comfort food',
          regions: [
            _internationalRegion('Japan', 'Tokyo', '🍣', [
              _internationalCity(
                'Japan',
                'Tokyo',
                'Tokyo',
                'Edomae sushi',
                'Nigiri made with carefully seasoned rice and fresh market seafood.',
                '🍣',
              ),
              _internationalCity(
                'Japan',
                'Tokyo',
                'Tokyo',
                'Monjayaki',
                'A savory griddled batter dish associated with Tokyo.',
                '🥘',
              ),
            ]),
            _internationalRegion('Japan', 'Osaka', '🍜', [
              _internationalCity(
                'Japan',
                'Osaka',
                'Osaka',
                'Takoyaki',
                'Round, savory batter bites traditionally filled with octopus.',
                '🐙',
              ),
              _internationalCity(
                'Japan',
                'Osaka',
                'Osaka',
                'Okonomiyaki',
                'A savory pancake layered with cabbage and regional toppings.',
                '🥞',
              ),
            ]),
          ],
        ),
        FoodCountry(
          name: 'Mexico',
          emoji: '🇲🇽',
          description: 'Bold chilies, corn traditions, and vibrant street food',
          regions: [
            _internationalRegion('Mexico', 'Oaxaca', '🌶️', [
              _internationalCity(
                'Mexico',
                'Oaxaca',
                'Oaxaca City',
                'Tlayuda',
                'A crisp, large corn tortilla topped with beans, cheese, and vegetables.',
                '🫓',
              ),
              _internationalCity(
                'Mexico',
                'Oaxaca',
                'Oaxaca City',
                'Mole negro',
                'A deeply layered sauce made with chilies, spices, and toasted ingredients.',
                '🍲',
              ),
            ]),
            _internationalRegion('Mexico', 'Jalisco', '🌮', [
              _internationalCity(
                'Mexico',
                'Jalisco',
                'Guadalajara',
                'Birria',
                'Slow-braised meat served with a fragrant chili broth.',
                '🍲',
              ),
              _internationalCity(
                'Mexico',
                'Jalisco',
                'Guadalajara',
                'Tacos al pastor',
                'Marinated spit-roasted pork served with pineapple and salsa.',
                '🌮',
              ),
            ]),
          ],
        ),
      ];

  static final List<FoodRegion> _indianStates = [
    _indianRegion('Andhra Pradesh', '🌶️', 'Visakhapatnam', 'Pulihora', 'Tangy tamarind rice tempered with spices and curry leaves.', 'Vijayawada', 'Gongura mamsam', 'A robust Andhra curry featuring tart gongura leaves and meat.'),
    _indianRegion('Arunachal Pradesh', '🍲', 'Itanagar', 'Thukpa', 'A warming noodle soup with vegetables and local herbs.', 'Tawang', 'Zan', 'A hearty millet porridge traditionally served with greens.'),
    _indianRegion('Assam', '🐟', 'Guwahati', 'Masor tenga', 'A light, tangy fish curry often finished with citrus.', 'Jorhat', 'Aloo pitika', 'Comforting mashed potatoes mixed with mustard oil, onion, and chili.'),
    _indianRegion('Bihar', '🥘', 'Patna', 'Litti chokha', 'Roasted wheat balls filled with sattu, served with smoky mashed vegetables.', 'Gaya', 'Khaja', 'A crisp, layered sweet pastry popular in Bihar.'),
    _indianRegion('Chhattisgarh', '🌾', 'Raipur', 'Chila', 'A savory rice and lentil pancake, crisp at the edges and soft inside.', 'Jagdalpur', 'Bafauri', 'Steamed lentil dumplings seasoned with local spices.'),
    _indianRegion('Goa', '🌊', 'Panaji', 'Goan fish curry', 'A coastal curry with coconut, tamarind, and fragrant spices.', 'Margao', 'Bebinca', 'A rich, layered Goan dessert traditionally baked one layer at a time.'),
    _indianRegion('Gujarat', '🥣', 'Ahmedabad', 'Dhokla', 'A soft, steamed fermented gram-flour snack with a mustard tempering.', 'Surat', 'Undhiyu', 'A seasonal mixed-vegetable dish slow-cooked with aromatic masala.'),
    _indianRegion('Haryana', '🌾', 'Gurugram', 'Bajra khichdi', 'A nourishing pearl millet and lentil one-pot meal.', 'Hisar', 'Kadhi pakora', 'Yogurt-based curry with gram-flour fritters and warming spices.'),
    _indianRegion('Himachal Pradesh', '🏔️', 'Shimla', 'Siddu', 'Steamed wheat bread with a savory filling, served with ghee.', 'Kangra', 'Madra', 'A slow-cooked yogurt curry with chickpeas and mountain spices.'),
    _indianRegion('Jharkhand', '🍃', 'Ranchi', 'Dhuska', 'A crisp, savory rice and lentil fritter often served with curry.', 'Deoghar', 'Thekua', 'A crunchy wheat-flour sweet flavored with jaggery.'),
    _indianRegion('Karnataka', '🥞', 'Bengaluru', 'Masala dosa', 'A crisp fermented rice crepe filled with spiced potato and served with chutney.', 'Mysuru', 'Bisi bele bath', 'A comforting rice, lentil, and vegetable dish with a fragrant spice blend.'),
    _indianRegion('Kerala', '🥥', 'Kochi', 'Appam and stew', 'Lacy fermented rice pancakes served with a gentle coconut-milk stew.', 'Kozhikode', 'Malabar biryani', 'Fragrant layered rice with spices and the distinctive flavors of the Malabar coast.'),
    _indianRegion('Madhya Pradesh', '🍋', 'Indore', 'Poha jalebi', 'Flattened rice with herbs and peanuts paired with a crisp syrupy sweet.', 'Bhopal', 'Bhutte ka kees', 'Grated corn cooked slowly with milk and mild spices.'),
    _indianRegion('Maharashtra', '🥪', 'Mumbai', 'Vada pav', 'A spiced potato fritter tucked into a pav with chutneys and dry garlic masala.', 'Pune', 'Misal pav', 'A spicy sprouted-bean curry topped with crunchy farsan and served with pav.'),
    _indianRegion('Manipur', '🌿', 'Imphal', 'Eromba', 'A bold mash of vegetables and fermented fish with local chilies.', 'Bishnupur', 'Singju', 'A fresh, crunchy salad of seasonal vegetables and herbs.'),
    _indianRegion('Meghalaya', '⛰️', 'Shillong', 'Jadoh', 'Fragrant rice cooked with local spices and traditionally served with meat.', 'Cherrapunji', 'Dohneiiong', 'A Khasi pork dish enriched with toasted black sesame.'),
    _indianRegion('Mizoram', '🍚', 'Aizawl', 'Bai', 'A gentle stew of vegetables, greens, and local herbs.', 'Lunglei', 'Sawhchiar', 'A comforting rice porridge cooked with meat and aromatics.'),
    _indianRegion('Nagaland', '🌶️', 'Kohima', 'Smoked pork with axone', 'Smoky pork cooked with fermented soybean and Naga chilies.', 'Dimapur', 'Galho', 'A rustic rice porridge with vegetables, greens, and meat.'),
    _indianRegion('Odisha', '🐚', 'Puri', 'Dalma', 'Lentils simmered with vegetables and a distinctive roasted spice blend.', 'Cuttack', 'Chhena poda', 'A baked cottage-cheese dessert with a caramelized crust.'),
    _indianRegion('Punjab', '🫓', 'Amritsar', 'Amritsari kulcha', 'A crisp, stuffed bread traditionally served with chickpea curry.', 'Ludhiana', 'Sarson da saag', 'Mustard greens slow-cooked and served with makki di roti.'),
    _indianRegion('Rajasthan', '🏜️', 'Jaipur', 'Dal baati churma', 'Baked wheat baati served with lentils and sweet churma.', 'Jodhpur', 'Ker sangri', 'A desert-bean and berry dish cooked with tangy Rajasthani spices.'),
    _indianRegion('Sikkim', '🏔️', 'Gangtok', 'Momos', 'Steamed dumplings filled with vegetables or meat, served with chili sauce.', 'Namchi', 'Gundruk soup', 'A warming soup made with fermented leafy greens.'),
    _indianRegion('Tamil Nadu', '🍚', 'Chennai', 'Idli sambar', 'Soft steamed rice cakes served with lentil-vegetable sambar.', 'Madurai', 'Jigarthanda', 'A chilled, creamy Madurai drink with a distinctive local syrup.'),
    _indianRegion('Telangana', '🍛', 'Hyderabad', 'Hyderabadi biryani', 'Aromatic layered rice and spices cooked in the celebrated Hyderabad style.', 'Warangal', 'Sarva pindi', 'A crisp pan-cooked rice-flour pancake with peanuts and chilies.'),
    _indianRegion('Tripura', '🌿', 'Agartala', 'Chakhwi', 'A traditional bamboo-shoot and vegetable dish with gentle seasoning.', 'Udaipur', 'Mosdeng serma', 'A smoky, fiery tomato chutney with local chilies.'),
    _indianRegion('Uttar Pradesh', '🫓', 'Lucknow', 'Tunday kebab', 'A delicate, melt-in-the-mouth kebab from Lucknow’s Awadhi tradition.', 'Varanasi', 'Banarasi tamatar chaat', 'A tangy, spiced tomato chaat finished with crisp toppings.'),
    _indianRegion('Uttarakhand', '🌲', 'Dehradun', 'Kafuli', 'A nourishing green-leaf curry thickened with local ingredients.', 'Almora', 'Bal mithai', 'A dark, fudgy sweet coated with tiny sugar balls.'),
    _indianRegion('West Bengal', '🐟', 'Kolkata', 'Kathi roll', 'Spiced fillings wrapped in a flaky paratha for a classic Kolkata street snack.', 'Darjeeling', 'Thukpa', 'A comforting noodle soup served across the Himalayan foothills.'),
    _indianRegion('Andaman and Nicobar Islands', '🏝️', 'Port Blair', 'Island fish curry', 'Fresh island fish simmered with coconut and fragrant coastal spices.', 'Havelock Island', 'Coconut prawn curry', 'Prawns cooked in a gently spiced coconut sauce.', isUnionTerritory: true),
    _indianRegion('Chandigarh', '🏙️', 'Chandigarh', 'Chole bhature', 'Spiced chickpeas served with pillowy, deep-fried bread.', 'Chandigarh', 'Amritsari kulcha', 'Stuffed leavened bread baked until crisp and golden.', isUnionTerritory: true),
    _indianRegion('Dadra and Nagar Haveli and Daman and Diu', '🌊', 'Silvassa', 'Ubadiyu', 'A seasonal mixed-vegetable preparation cooked with regional spices.', 'Daman', 'Daman seafood curry', 'Coastal seafood simmered with a tangy, aromatic masala.', isUnionTerritory: true),
    _indianRegion('Delhi', '🏛️', 'Old Delhi', 'Nihari', 'A slow-cooked, deeply spiced stew with roots in Old Delhi cuisine.', 'New Delhi', 'Chole bhature', 'Delhi-style chickpeas paired with airy fried bread.', isUnionTerritory: true),
    _indianRegion('Jammu and Kashmir', '🏔️', 'Srinagar', 'Rogan josh', 'A fragrant Kashmiri curry colored with aromatic spices.', 'Jammu', 'Kalari kulcha', 'Local ripened cheese seared until golden and served with bread.', isUnionTerritory: true),
    _indianRegion('Ladakh', '❄️', 'Leh', 'Thukpa', 'A warming noodle soup suited to the high-altitude Himalayan climate.', 'Kargil', 'Chhutagi', 'Bow-tie shaped pasta cooked in a hearty, warming broth.', isUnionTerritory: true),
    _indianRegion('Lakshadweep', '🏝️', 'Kavaratti', 'Tuna curry', 'Island tuna cooked with coconut, chili, and coastal spices.', 'Agatti', 'Coconut rice', 'A fragrant rice dish enriched with fresh coconut.', isUnionTerritory: true),
    _indianRegion('Puducherry', '🌴', 'Puducherry', 'Pondicherry fish curry', 'A coastal fish curry reflecting local Tamil and Creole influences.', 'Karaikal', 'Karaikal crab masala', 'Crab cooked with peppery spices and a rich regional masala.', isUnionTerritory: true),
  ];

FoodRegion _indianRegion(
  String name,
  String emoji,
  String cityOne,
  String dishOne,
  String descriptionOne,
  String cityTwo,
  String dishTwo,
  String descriptionTwo, {
  bool isUnionTerritory = false,
}) {
  final firstCity = _cityWithDish(
    'India',
    name,
    cityOne,
    dishOne,
    descriptionOne,
    emoji,
  );
  final cities = cityOne == cityTwo
      ? [
          FoodCity(
            name: cityOne,
            dishes: [
              ...firstCity.dishes,
              ..._cityWithDish(
                'India',
                name,
                cityTwo,
                dishTwo,
                descriptionTwo,
                emoji,
              ).dishes,
            ],
          ),
        ]
      : [
          firstCity,
          _cityWithDish(
            'India',
            name,
            cityTwo,
            dishTwo,
            descriptionTwo,
            emoji,
          ),
        ];
  return FoodRegion(
    name: name,
    emoji: emoji,
    isUnionTerritory: isUnionTerritory,
    cities: cities,
    culturalNote: _foodCulture('India', name, dishOne),
  );
}

FoodRegion _internationalRegion(
  String country,
  String name,
  String emoji,
  List<FoodCity> cities,
) =>
    FoodRegion(
      name: name,
      emoji: emoji,
      cities: cities,
      culturalNote: _foodCulture(country, name, cities.first.dishes.first.name),
    );

FoodCity _internationalCity(
  String country,
  String region,
  String city,
  String dish,
  String description,
  String emoji,
) =>
    _cityWithDish(country, region, city, dish, description, emoji);

FoodCity _cityWithDish(
  String country,
  String region,
  String city,
  String dish,
  String description,
  String emoji,
) {
  final id = [
    country,
    region,
    city,
    dish,
  ].map(_slug).join('-');
  final photoIndex =
      dish.codeUnits.fold<int>(0, (total, unit) => total + unit) %
          _foodPhotos.length;
  final category = _categoryFor(dish);
  return FoodCity(
    name: city,
    dishes: [
      FoodDish(
        id: id,
        name: dish,
        country: country,
        region: region,
        city: city,
        description: description,
        imageUrl: _foodPhotos[photoIndex],
        emoji: emoji,
        category: category,
        ingredients: _ingredientsFor(dish, description, category),
        culturalNote: _foodCulture(country, region, dish),
      ),
    ],
  );
}

DishCategory _categoryFor(String dish) {
  if (_dessertNames.contains(dish)) {
    return DishCategory.desserts;
  }
  if (_snackNames.contains(dish)) {
    return DishCategory.snacks;
  }
  if (_breakfastNames.contains(dish)) {
    return DishCategory.breakfast;
  }
  return DishCategory.lunch;
}

List<String> _ingredientsFor(
  String dish,
  String description,
  DishCategory category,
) {
  final curatedIngredients = _signatureIngredients[dish];
  if (curatedIngredients != null) {
    return curatedIngredients;
  }

  const ingredientTerms = [
    'rice flour',
    'mustard greens',
    'fermented soybean',
    'gram flour',
    'coconut milk',
    'black sesame',
    'chickpeas',
    'lentils',
    'peanuts',
    'bamboo shoots',
    'curry leaves',
    'rice',
    'wheat',
    'millet',
    'potato',
    'coconut',
    'fish',
    'tamarind',
    'yogurt',
    'corn',
    'beans',
    'sesame',
    'chili',
    'vegetables',
    'noodles',
    'cheese',
    'basil',
    'tomato',
    'aubergine',
    'meat',
    'pork',
    'herbs',
    'jaggery',
    'eggs',
    'milk',
    'seafood',
    'sattu',
    'saffron',
    'garlic',
    'onion',
    'ginger',
    'spices',
  ];
  final lowerDescription = description.toLowerCase();
  final ingredients = ingredientTerms
      .where((ingredient) => lowerDescription.contains(ingredient))
      .map((ingredient) => ingredient[0].toUpperCase() + ingredient.substring(1))
      .toList();
  if (ingredients.isNotEmpty) {
    return ingredients;
  }
  return switch (category) {
    DishCategory.breakfast => ['Grains', 'Local produce', 'Regional spices'],
    DishCategory.lunch => ['Seasonal ingredients', 'Regional spices'],
    DishCategory.snacks => ['Grains or legumes', 'Local spices'],
    DishCategory.desserts => ['Regional sweetener', 'Dairy or grain base'],
  };
}

String _foodCulture(String country, String region, String dish) {
  if (country == 'India') {
    final regionNote = _indiaCulture[region] ??
        'Local ingredients and family recipes shape the food traditions of $region.';
    return '$regionNote $dish is one example of flavors shared across the region.';
  }
  if (country == 'Italy') {
    return 'The cooking of $region celebrates local ingredients, seasonal markets, and recipes passed from one generation to the next. $dish is a well-known expression of that regional table.';
  }
  if (country == 'Japan') {
    return '$region food culture values seasonality, careful preparation, and balance. $dish reflects a local style enjoyed in everyday meals and neighborhood food traditions.';
  }
  return 'The food traditions of $region bring together local corn, chilies, and family techniques. $dish is one example of the region’s vibrant shared food culture.';
}

String _slug(String value) => value
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-|-$'), '');
