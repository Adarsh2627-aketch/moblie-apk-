import 'package:flutter_test/flutter_test.dart';

import 'package:regional_dish_explorer/app.dart';

Future<void> _signIn(WidgetTester tester) async {
  await tester.enterText(
    find.byKey(const ValueKey('login-email')),
    'food@example.com',
  );
  await tester.enterText(
    find.byKey(const ValueKey('login-password')),
    'secret123',
  );
  await tester.tap(find.text('Sign in'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Login validates required fields and email format', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('login-email')),
      'not-an-email',
    );
    await tester.enterText(
      find.byKey(const ValueKey('login-password')),
      'secret123',
    );
    await tester.tap(find.text('Sign in'));
    await tester.pumpAndSettle();

    expect(find.text('Enter a valid email address'), findsOneWidget);
  });

  testWidgets('Valid login form opens the app shell', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);

    expect(find.text('Popular dishes'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('App shell shows dish discovery homepage', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    expect(find.text('Find your next\nfavorite flavor.'), findsOneWidget);
    expect(find.text('Popular dishes'), findsOneWidget);
    expect(find.text('Search dishes, regions...'), findsOneWidget);
    expect(find.text('Masala dosa'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Search filters popular dishes by name', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.enterText(
      find.byType(TextField),
      'payasam',
    );
    await tester.pumpAndSettle();

    expect(find.text('Payasam'), findsOneWidget);
    expect(find.text('Masala dosa'), findsNothing);
  });

  testWidgets('Bottom navigation opens each destination', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Explore regional cuisines'), findsOneWidget);

    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('No bookmarks yet'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Food explorer'), findsOneWidget);
  });

  testWidgets('Bookmarks offers a path to Explore', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore dishes'));
    await tester.pumpAndSettle();

    expect(find.text('Explore regional cuisines'), findsOneWidget);
  });
}
