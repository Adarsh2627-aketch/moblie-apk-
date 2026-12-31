import 'package:material_ui/material_ui.dart';

import 'models/food_dish.dart';
import 'screens/bookmarks_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/dish_detail_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/history_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/signup_screen.dart';
import 'services/food_catalog.dart';
import 'theme/app_theme.dart';

class RegionalDishExplorerApp extends StatefulWidget {
  const RegionalDishExplorerApp({super.key});

  @override
  State<RegionalDishExplorerApp> createState() =>
      _RegionalDishExplorerAppState();
}

class _RegionalDishExplorerAppState extends State<RegionalDishExplorerApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  final _navigatorKey = GlobalKey<NavigatorState>();
  int _selectedIndex = 0;
  bool _hasSignedIn = false;
  bool _showSignup = false;
  String _userName = 'Food explorer';
  String _userEmail = '';
  final Set<String> _bookmarkedDishIds = {};
  final List<FoodDish> _recentDishes = [];

  List<FoodDish> get _bookmarkedDishes => FoodCatalog.allDishes
      .where((dish) => _bookmarkedDishIds.contains(dish.id))
      .toList();

  void _signIn() {
    setState(() {
      _showSignup = false;
      _hasSignedIn = true;
      _userName = 'Food explorer';
      _userEmail = '';
    });
  }

  void _register(String name, String email) {
    setState(() {
      _showSignup = false;
      _hasSignedIn = true;
      _userName = name;
      _userEmail = email;
    });
  }

  void _toggleBookmark(FoodDish dish) {
    setState(() {
      if (_bookmarkedDishIds.contains(dish.id)) {
        _bookmarkedDishIds.remove(dish.id);
      } else {
        _bookmarkedDishIds.add(dish.id);
      }
    });
  }

  void _openDish(FoodDish dish) {
    setState(() {
      _recentDishes.removeWhere((recentDish) => recentDish.id == dish.id);
      _recentDishes.insert(0, dish);
      if (_recentDishes.length > 20) {
        _recentDishes.removeLast();
      }
    });
    _navigatorKey.currentState!
        .push(
          MaterialPageRoute<void>(
            builder: (context) => DishDetailScreen(
              dish: dish,
              isBookmarked: _bookmarkedDishIds.contains(dish.id),
              onBookmarkTap: () => _toggleBookmark(dish),
            ),
          ),
        )
        .then((_) {
          if (mounted) {
            setState(() {});
          }
        });
  }

  void _clearHistory() {
    setState(_recentDishes.clear);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        bookmarkedDishIds: _bookmarkedDishIds,
        onDishTap: _openDish,
        onBookmarkTap: _toggleBookmark,
        onExplore: () => setState(() => _selectedIndex = 1),
      ),
      ExploreScreen(
        bookmarkedDishIds: _bookmarkedDishIds,
        onDishTap: _openDish,
        onBookmarkTap: _toggleBookmark,
      ),
      BookmarksScreen(
        bookmarkedDishes: _bookmarkedDishes,
        onExplore: () => setState(() => _selectedIndex = 1),
        onDishTap: _openDish,
        onBookmarkTap: _toggleBookmark,
      ),
      HistoryScreen(
        recentDishes: _recentDishes,
        bookmarkedDishIds: _bookmarkedDishIds,
        onDishTap: _openDish,
        onBookmarkTap: _toggleBookmark,
        onClearHistory: _clearHistory,
        onExplore: () => setState(() => _selectedIndex = 1),
      ),
      ProfileScreen(
        name: _userName,
        email: _userEmail,
        bookmarkCount: _bookmarkedDishIds.length,
        historyCount: _recentDishes.length,
        onSignOut: () => setState(() {
          _hasSignedIn = false;
          _selectedIndex = 0;
        }),
      ),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
      title: 'Regional Dish Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _hasSignedIn
          ? Scaffold(
              body: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1180),
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: destinations,
                  ),
                ),
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.explore_outlined),
                    selectedIcon: Icon(Icons.explore),
                    label: 'Explore',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.bookmark_border),
                    selectedIcon: Icon(Icons.bookmark),
                    label: 'Bookmarks',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.history_outlined),
                    selectedIcon: Icon(Icons.history),
                    label: 'History',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            )
          : _showSignup
              ? SignupScreen(
                  onRegister: _register,
                  onBackToLogin: () => setState(() => _showSignup = false),
                )
              : LoginScreen(
                  onSignIn: _signIn,
                  onCreateAccount: () =>
                      setState(() => _showSignup = true),
                ),
    );
  }
}
