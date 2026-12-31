import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';
import '../widgets/dish_card.dart';

class DishDetailScreen extends StatefulWidget {
  const DishDetailScreen({
    super.key,
    required this.dish,
    required this.isBookmarked,
    required this.onBookmarkTap,
  });

  final FoodDish dish;
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;

  @override
  State<DishDetailScreen> createState() => _DishDetailScreenState();
}

class _DishDetailScreenState extends State<DishDetailScreen> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  @override
  void didUpdateWidget(covariant DishDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isBookmarked != widget.isBookmarked) {
      _isBookmarked = widget.isBookmarked;
    }
  }

  void _toggleBookmark() {
    widget.onBookmarkTap();
    setState(() => _isBookmarked = !_isBookmarked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dish details'),
        actions: [
          IconButton(
            tooltip: _isBookmarked ? 'Remove bookmark' : 'Bookmark dish',
            onPressed: _toggleBookmark,
            icon: Icon(
              _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              color: _isBookmarked ? colors.primary : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          DishPhoto(
            dish: widget.dish,
            height: 280,
            borderRadius: BorderRadius.circular(0),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.dish.name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.place_outlined, color: colors.primary),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        widget.dish.origin,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Chip(
                  avatar: const Icon(Icons.restaurant, size: 16),
                  label: Text(widget.dish.category.label),
                ),
                const SizedBox(height: 24),
                Text(
                  'About this dish',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.dish.description,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    height: 1.55,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Key ingredients',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final ingredient in widget.dish.ingredients)
                      Chip(label: Text(ingredient)),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Food culture',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.dish.culturalNote,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    height: 1.55,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: FilledButton.icon(
                    onPressed: _toggleBookmark,
                    icon: Icon(
                      _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                    ),
                    label: Text(
                      _isBookmarked
                          ? 'Remove from bookmarks'
                          : 'Save this dish',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
