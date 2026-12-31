import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';
import '../services/food_catalog.dart';
import '../widgets/dish_card.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _query = '';
  DishCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final query = _query.toLowerCase();
    final matchingCountries = FoodCatalog.countries.where((country) {
      return country.name.toLowerCase().contains(query) ||
          country.regions.any(
            (region) =>
                region.name.toLowerCase().contains(query) ||
                region.cities.any(
                  (city) =>
                      city.name.toLowerCase().contains(query) ||
                      city.dishes.any(
                        (dish) => dish.name.toLowerCase().contains(query),
                      ),
                ),
          );
    }).toList();
    final matchingDishes =
        query.isEmpty && _selectedCategory == null
            ? <FoodDish>[]
            : FoodCatalog.allDishes.where((dish) {
                final matchesCategory =
                    _selectedCategory == null ||
                    dish.category == _selectedCategory;
                final matchesQuery = query.isEmpty ||
                    dish.name.toLowerCase().contains(query) ||
                    dish.country.toLowerCase().contains(query) ||
                    dish.region.toLowerCase().contains(query) ||
                    dish.city.toLowerCase().contains(query);
                return matchesCategory && matchesQuery;
              }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text(
            'Explore regional cuisines',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Choose a country, region, or city to discover its food.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            onChanged: (value) => setState(() => _query = value.trim()),
            decoration: InputDecoration(
              hintText: 'Search destinations or dishes',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () => setState(() => _query = ''),
                      icon: const Icon(Icons.close),
                    ),
              filled: true,
              fillColor: colors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(color: colors.outlineVariant),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Browse by meal',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: _selectedCategory == null,
                onSelected: (_) => setState(() => _selectedCategory = null),
                showCheckmark: false,
              ),
              for (final category in DishCategory.values)
                ChoiceChip(
                  label: Text(category.label),
                  selected: _selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                  showCheckmark: false,
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            _query.isEmpty ? 'Countries' : 'Matching destinations',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          if (matchingCountries.isEmpty && matchingDishes.isEmpty)
            const _EmptySearchResult()
          else if (matchingCountries.isNotEmpty)
            _CountryGrid(
              countries: matchingCountries,
              bookmarkedDishIds: widget.bookmarkedDishIds,
              onDishTap: widget.onDishTap,
              onBookmarkTap: widget.onBookmarkTap,
            ),
          if (matchingDishes.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(
              'Matching dishes (${matchingDishes.length})',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            _DishGrid(
              dishes: matchingDishes,
              bookmarkedDishIds: widget.bookmarkedDishIds,
              onDishTap: widget.onDishTap,
              onBookmarkTap: widget.onBookmarkTap,
            ),
          ],
        ],
      ),
    );
  }
}

class _CountryGrid extends StatelessWidget {
  const _CountryGrid({
    required this.countries,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final List<FoodCountry> countries;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 540 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: countries.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 158,
          ),
          itemBuilder: (context, index) {
            final country = countries[index];
            return _CountryCard(
              country: country,
              bookmarkedDishIds: bookmarkedDishIds,
              onDishTap: onDishTap,
              onBookmarkTap: onBookmarkTap,
            );
          },
        );
      },
    );
  }
}

class _CountryCard extends StatelessWidget {
  const _CountryCard({
    required this.country,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final FoodCountry country;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => _RegionGridScreen(
              country: country,
              bookmarkedDishIds: bookmarkedDishIds,
              onDishTap: onDishTap,
              onBookmarkTap: onBookmarkTap,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(country.emoji, style: const TextStyle(fontSize: 30)),
              const Spacer(),
              Text(
                country.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                country.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RegionGridScreen extends StatefulWidget {
  const _RegionGridScreen({
    required this.country,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final FoodCountry country;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  State<_RegionGridScreen> createState() => _RegionGridScreenState();
}

class _RegionGridScreenState extends State<_RegionGridScreen> {
  bool _showUnionTerritories = false;

  @override
  Widget build(BuildContext context) {
    final regions = widget.country.regions
        .where(
          (region) =>
              !_showUnionTerritories || region.isUnionTerritory,
        )
        .toList();
    final isIndia = widget.country.name == 'India';
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(widget.country.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            Text(
              isIndia ? 'Indian states & union territories' : 'Regions',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              isIndia
                  ? 'Explore food traditions across all 28 states and 8 union territories.'
                  : 'Choose a region to discover its cities and traditional dishes.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
            if (isIndia) ...[
              const SizedBox(height: 18),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text('All (36)'),
                    selected: !_showUnionTerritories,
                    onSelected: (_) =>
                        setState(() => _showUnionTerritories = false),
                  ),
                  ChoiceChip(
                    label: const Text('Union territories (8)'),
                    selected: _showUnionTerritories,
                    onSelected: (_) =>
                        setState(() => _showUnionTerritories = true),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 660
                    ? 4
                    : constraints.maxWidth >= 420
                        ? 3
                        : 2;
                return GridView.builder(
                  key: const ValueKey('destination-regions-grid'),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: regions.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 104,
                  ),
                  itemBuilder: (context, index) => _RegionCard(
                    region: regions[index],
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => _CityListScreen(
                          region: regions[index],
                          bookmarkedDishIds: widget.bookmarkedDishIds,
                          onDishTap: widget.onDishTap,
                          onBookmarkTap: widget.onBookmarkTap,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _RegionCard extends StatelessWidget {
  const _RegionCard({required this.region, required this.onTap});

  final FoodRegion region;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: colors.surface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Text(region.emoji, style: const TextStyle(fontSize: 24)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      region.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${region.cities.length} cities',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CityListScreen extends StatelessWidget {
  const _CityListScreen({
    required this.region,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final FoodRegion region;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(region.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Choose a city',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Explore dishes rooted in ${region.name}.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          const SizedBox(height: 16),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_stories, color: colors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Food traditions',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: colors.onPrimaryContainer,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    region.culturalNote,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colors.onPrimaryContainer,
                          height: 1.4,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (final city in region.cities)
            Card(
              color: colors.surface,
              child: ListTile(
                leading: Icon(Icons.location_city, color: colors.primary),
                title: Text(city.name),
                subtitle: Text(
                  '${city.dishes.length} traditional ${city.dishes.length == 1 ? 'dish' : 'dishes'}',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => _DishListScreen(
                      city: city,
                      bookmarkedDishIds: bookmarkedDishIds,
                      onDishTap: onDishTap,
                      onBookmarkTap: onBookmarkTap,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DishListScreen extends StatelessWidget {
  const _DishListScreen({
    required this.city,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final FoodCity city;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(city.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Traditional dishes',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 16),
          _DishGrid(
            dishes: city.dishes,
            bookmarkedDishIds: bookmarkedDishIds,
            onDishTap: onDishTap,
            onBookmarkTap: onBookmarkTap,
          ),
        ],
      ),
    );
  }
}

class _DishGrid extends StatelessWidget {
  const _DishGrid({
    required this.dishes,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final List<FoodDish> dishes;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 560 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dishes.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 226,
          ),
          itemBuilder: (context, index) {
            final dish = dishes[index];
            return DishCard(
              dish: dish,
              isBookmarked: bookmarkedDishIds.contains(dish.id),
              onTap: () => onDishTap(dish),
              onBookmarkTap: () => onBookmarkTap(dish),
            );
          },
        );
      },
    );
  }
}

class _EmptySearchResult extends StatelessWidget {
  const _EmptySearchResult();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Text(
        'No destinations or dishes matched. Try another search.',
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
