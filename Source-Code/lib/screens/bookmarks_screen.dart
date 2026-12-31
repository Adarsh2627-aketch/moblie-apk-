import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';
import '../widgets/dish_card.dart';

class BookmarksScreen extends StatelessWidget {
  const BookmarksScreen({
    super.key,
    required this.bookmarkedDishes,
    required this.onExplore,
    required this.onDishTap,
    required this.onBookmarkTap,
  });

  final List<FoodDish> bookmarkedDishes;
  final VoidCallback onExplore;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (bookmarkedDishes.isEmpty) {
      return SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Icon(
                    Icons.bookmark_border,
                    size: 40,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'No bookmarks yet',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Save dishes you love and they will be easy to find here.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onExplore,
                  icon: const Icon(Icons.explore_outlined),
                  label: const Text('Explore dishes'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          Text(
            'Your bookmarks',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${bookmarkedDishes.length} saved ${bookmarkedDishes.length == 1 ? 'dish' : 'dishes'}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 560 ? 3 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: bookmarkedDishes.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 226,
                ),
                itemBuilder: (context, index) {
                  final dish = bookmarkedDishes[index];
                  return DishCard(
                    dish: dish,
                    isBookmarked: true,
                    onTap: () => onDishTap(dish),
                    onBookmarkTap: () => onBookmarkTap(dish),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
