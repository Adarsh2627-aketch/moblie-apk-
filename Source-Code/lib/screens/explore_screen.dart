import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const _regions = [
    _Region(
      name: 'South India',
      description: 'Comforting classics, bold spices, and coastal flavors',
      emoji: '🥥',
      dishes: ['Masala dosa', 'Hyderabadi biryani', 'Kerala payasam'],
    ),
    _Region(
      name: 'North India',
      description: 'Rich curries, fragrant rice, and tandoor favorites',
      emoji: '🫓',
      dishes: ['Chole bhature', 'Kashmiri rogan josh', 'Amritsari kulcha'],
    ),
    _Region(
      name: 'West India',
      description: 'Sweet, savory, and wonderfully vibrant street food',
      emoji: '🥘',
      dishes: ['Vada pav', 'Dhokla', 'Goan fish curry'],
    ),
    _Region(
      name: 'East & Northeast',
      description: 'Fresh herbs, delicate spices, and unique local staples',
      emoji: '🍚',
      dishes: ['Kosha mangsho', 'Assam laksa', 'Momos'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
            'Travel across India, one delicious dish at a time.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          for (final region in _regions) ...[
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: colors.surface,
              child: ExpansionTile(
                leading: CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Text(region.emoji),
                ),
                title: Text(
                  region.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(region.description),
                children: [
                  for (final dish in region.dishes)
                    ListTile(
                      dense: true,
                      leading: Icon(
                        Icons.restaurant,
                        size: 18,
                        color: colors.primary,
                      ),
                      title: Text(dish),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Region {
  const _Region({
    required this.name,
    required this.description,
    required this.emoji,
    required this.dishes,
  });

  final String name;
  final String description;
  final String emoji;
  final List<String> dishes;
}
