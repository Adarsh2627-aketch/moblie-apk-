import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';
import '../widgets/dish_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.recentDishes,
    required this.bookmarkedDishIds,
    required this.onDishTap,
    required this.onBookmarkTap,
    required this.onClearHistory,
    required this.onExplore,
  });

  final List<FoodDish> recentDishes;
  final Set<String> bookmarkedDishIds;
  final ValueChanged<FoodDish> onDishTap;
  final ValueChanged<FoodDish> onBookmarkTap;
  final VoidCallback onClearHistory;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (recentDishes.isEmpty) {
      return SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.history, size: 52, color: colors.primary),
                const SizedBox(height: 16),
                Text(
                  'No recent dishes',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Dishes you open will appear here for a quick return.',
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
          Row(
            children: [
              Expanded(
                child: Text(
                  'Recently viewed',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: onClearHistory,
                icon: const Icon(Icons.delete_outline),
                label: const Text('Clear'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 560 ? 3 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recentDishes.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 226,
                ),
                itemBuilder: (context, index) {
                  final dish = recentDishes[index];
                  return DishCard(
                    dish: dish,
                    isBookmarked: bookmarkedDishIds.contains(dish.id),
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
