import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';
import '../services/food_catalog.dart';
import '../widgets/dish_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
    required this.onExplore,
  });

  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;
  final VoidCallback onExplore;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  DishCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final query = _searchQuery.toLowerCase();
    final sourceDishes =
        query.isEmpty && _selectedCategory == null
            ? FoodCatalog.popularDishes
            : FoodCatalog.allDishes;
    final dishes = sourceDishes.where((dish) {
      final matchesCategory =
          _selectedCategory == null || dish.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          dish.name.toLowerCase().contains(query) ||
          dish.country.toLowerCase().contains(query) ||
          dish.region.toLowerCase().contains(query) ||
          dish.city.toLowerCase().contains(query) ||
          dish.description.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Text(
            'REGIONAL DISH EXPLORER',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Find your next\nfavorite flavor.',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.12,
                  ),
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.restaurant_menu, color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value.trim()),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search dishes, countries, states, cities...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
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
          if (_searchQuery.isEmpty) ...[
            const SizedBox(height: 22),
            _buildSpotlight(context),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Explore destinations',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: widget.onExplore,
                  child: const Text('See all'),
                ),
              ],
            ),
            const SizedBox(height: 26),
          ] else
            const SizedBox(height: 24),
          Text(
            'Meal categories',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                  showCheckmark: false,
                ),
                for (final category in DishCategory.values) ...[
                  const SizedBox(width: 8),
                  ChoiceChip(
                    label: Text(category.label),
                    selected: _selectedCategory == category,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = category),
                    showCheckmark: false,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  _searchQuery.isNotEmpty
                      ? 'Search results'
                      : _selectedCategory == null
                          ? 'Popular dishes'
                          : '${_selectedCategory!.label} dishes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                '${dishes.length} dishes',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (dishes.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  Icon(Icons.search_off, size: 36, color: colors.outline),
                  const SizedBox(height: 10),
                  Text(
                    'No dishes or destinations found. Try another search.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            )
          else
            _DishGrid(
              dishes: dishes,
              bookmarkedDishIds: widget.bookmarkedDishIds,
              onDishTap: widget.onDishTap,
              onBookmarkTap: widget.onBookmarkTap,
            ),
        ],
      ),
    );
  }

  Widget _buildSpotlight(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 192,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF155E52), Color(0xFF278879)],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -25,
            bottom: -72,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 18, 18),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "TODAY'S SPOTLIGHT",
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 9),
                      const Text(
                        'A taste of\nHyderabad',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.08,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Discover the stories behind every bite',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: widget.onExplore,
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Explore now  →'),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 104,
                  height: 104,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.surface.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Text('🍛', style: TextStyle(fontSize: 56)),
                ),
              ],
            ),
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
