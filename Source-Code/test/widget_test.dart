import 'dart:ui' show Size;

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

  testWidgets('Registration collects user details and opens the app', (
    tester,
  ) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await tester.tap(find.text('Create an account'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('signup-name')),
      'Asha Patel',
    );
    await tester.enterText(
      find.byKey(const ValueKey('signup-email')),
      'asha@example.com',
    );
    await tester.enterText(
      find.byKey(const ValueKey('signup-password')),
      'explorer123',
    );
    await tester.enterText(
      find.byKey(const ValueKey('signup-confirm-password')),
      'explorer123',
    );
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Asha Patel'), findsOneWidget);
    expect(find.text('asha@example.com'), findsOneWidget);
  });

  testWidgets('App shell shows dish discovery homepage', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    expect(find.text('Find your next\nfavorite flavor.'), findsOneWidget);
    expect(find.text('Popular dishes'), findsOneWidget);
    expect(
      find.text('Search dishes, countries, states, cities...'),
      findsOneWidget,
    );
    expect(find.text('Masala dosa'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('App shell fits a narrow Android viewport', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);

    expect(find.text('Popular dishes'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Search filters popular dishes by name', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.enterText(
      find.byType(TextField),
      'misal pav',
    );
    await tester.pumpAndSettle();

    expect(find.text('Misal pav'), findsOneWidget);
    expect(find.text('Masala dosa'), findsNothing);
  });

  testWidgets('Meal categories filter the dish cards', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.ensureVisible(find.text('Breakfast'));
    await tester.tap(find.text('Breakfast'));
    await tester.pumpAndSettle();

    expect(find.text('Breakfast dishes'), findsOneWidget);
    expect(find.text('Masala dosa'), findsOneWidget);
    expect(find.text('Hyderabadi biryani'), findsNothing);
  });

  testWidgets('Explore search matches destinations and dishes', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'Tokyo',
    );
    await tester.pumpAndSettle();

    expect(find.text('Japan'), findsOneWidget);
    expect(find.text('Edomae sushi'), findsOneWidget);
  });

  testWidgets('Explore includes all Indian states and union territories', (
    tester,
  ) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('India'));
    await tester.pumpAndSettle();

    expect(find.text('All (36)'), findsOneWidget);
    expect(find.text('Union territories (8)'), findsOneWidget);
    expect(find.text('Andhra Pradesh'), findsOneWidget);
    await tester.tap(find.text('Union territories (8)'));
    await tester.pumpAndSettle();
    expect(find.text('Andaman and Nicobar Islands'), findsOneWidget);
    await tester.ensureVisible(find.text('Puducherry'));
    expect(find.text('Puducherry'), findsOneWidget);
    expect(find.text('Andhra Pradesh'), findsNothing);
  });

  testWidgets('Destination browsing opens a dish detail screen', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('India'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Andhra Pradesh'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Visakhapatnam'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Pulihora'));
    await tester.pumpAndSettle();

    expect(find.text('Dish details'), findsOneWidget);
    expect(find.text('Visakhapatnam, Andhra Pradesh, India'), findsOneWidget);
    expect(find.text('About this dish'), findsOneWidget);
    expect(find.text('Key ingredients'), findsOneWidget);
    expect(find.text('Food culture'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Recently viewed'), findsOneWidget);
    expect(find.text('Pulihora'), findsOneWidget);
    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(find.text('No recent dishes'), findsOneWidget);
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

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('No recent dishes'), findsOneWidget);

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

  testWidgets('Home dish cards can be saved and removed', (tester) async {
    await tester.pumpWidget(const RegionalDishExplorerApp());
    await _signIn(tester);
    await tester.tap(find.byTooltip('Bookmark dish').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();

    expect(find.text('Your bookmarks'), findsOneWidget);
    expect(find.text('Hyderabadi biryani'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove bookmark').first);
    await tester.pumpAndSettle();
    expect(find.text('No bookmarks yet'), findsOneWidget);
  });
}
