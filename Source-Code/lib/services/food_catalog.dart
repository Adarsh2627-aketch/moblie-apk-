import '../models/food_dish.dart';

const _foodPhotos = [
  'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1585937421612-70a008356fbe?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1630384060421-cb20d0e0649d?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1601050690597-df0568f70950?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=1000&q=85',
  'https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1000&q=85',
];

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
            _internationalRegion('Lazio', '🍝', [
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
            _internationalRegion('Sicily', '🍋', [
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
            _internationalRegion('Tokyo', '🍣', [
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
            _internationalRegion('Osaka', '🍜', [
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
            _internationalRegion('Oaxaca', '🌶️', [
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
            _internationalRegion('Jalisco', '🌮', [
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
  );
}

FoodRegion _internationalRegion(
  String name,
  String emoji,
  List<FoodCity> cities,
) =>
    FoodRegion(name: name, emoji: emoji, cities: cities);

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
      ),
    ],
  );
}

String _slug(String value) => value
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
    .replaceAll(RegExp(r'^-|-$'), '');
