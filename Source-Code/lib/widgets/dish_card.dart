import 'package:material_ui/material_ui.dart';

import '../models/food_dish.dart';

class DishPhoto extends StatelessWidget {
  const DishPhoto({
    super.key,
    required this.dish,
    this.height,
    this.borderRadius = BorderRadius.zero,
  });

  final FoodDish dish;
  final double? height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Image.network(
          dish.imageUrl,
          fit: BoxFit.cover,
          semanticLabel: dish.name,
          loadingBuilder: (context, child, progress) {
            if (progress == null) {
              return child;
            }
            return _placeholder(colors, isLoading: true);
          },
          errorBuilder: (context, error, stackTrace) => _placeholder(colors),
        ),
      ),
    );
  }

  Widget _placeholder(ColorScheme colors, {bool isLoading = false}) =>
      ColoredBox(
        color: colors.primaryContainer,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(dish.emoji, style: const TextStyle(fontSize: 56)),
              if (isLoading)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                Text(
                  'Photo unavailable',
                  style: TextStyle(color: colors.onPrimaryContainer),
                ),
            ],
          ),
        ),
      );
}

class DishCard extends StatefulWidget {
  const DishCard({
    super.key,
    required this.dish,
    required this.isBookmarked,
    required this.onTap,
    required this.onBookmarkTap,
  });

  final FoodDish dish;
  final bool isBookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  @override
  State<DishCard> createState() => _DishCardState();
}

class _DishCardState extends State<DishCard> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.isBookmarked;
  }

  @override
  void didUpdateWidget(covariant DishCard oldWidget) {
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
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      color: colors.surface,
      child: InkWell(
        onTap: widget.onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                DishPhoto(dish: widget.dish, height: 142),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Material(
                    color: colors.surface.withValues(alpha: 0.9),
                    shape: const CircleBorder(),
                    child: IconButton(
                      tooltip: _isBookmarked
                          ? 'Remove bookmark'
                          : 'Bookmark dish',
                      onPressed: _toggleBookmark,
                      icon: Icon(
                        _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                        color:
                            _isBookmarked ? colors.primary : colors.onSurface,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.dish.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.dish.city}, ${widget.dish.region}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
