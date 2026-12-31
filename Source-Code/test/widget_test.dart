import 'package:flutter_test/flutter_test.dart';

import 'package:regional_dish_explorer/app.dart';

void main() {
  testWidgets('App shell shows dish discovery homepage', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    expect(find.text('Find your next\nfavorite flavor.'), findsOneWidget);
    expect(find.text('Popular dishes'), findsOneWidget);
    expect(find.text('Search dishes, regions...'), findsOneWidget);
    expect(find.text('Masala dosa'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Search filters popular dishes by name', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await tester.enterText(
      find.byType(TextField),
      'payasam',
    );
    await tester.pumpAndSettle();

    expect(find.text('Payasam'), findsOneWidget);
    expect(find.text('Masala dosa'), findsNothing);
  });
}
