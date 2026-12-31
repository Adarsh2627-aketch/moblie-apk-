import 'package:material_ui/material_ui.dart';

import 'screens/bookmarks_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

class RegionalDishExplorerApp extends StatefulWidget {
  const RegionalDishExplorerApp({super.key});

  @override
  State<RegionalDishExplorerApp> createState() =>
      _RegionalDishExplorerAppState();
}

class _RegionalDishExplorerAppState extends State<RegionalDishExplorerApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = 0;
  bool _hasSignedIn = false;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      const DashboardScreen(),
      const ExploreScreen(),
      BookmarksScreen(
        onExplore: () => setState(() => _selectedIndex = 1),
      ),
      const ProfileScreen(),
    ];

    return MaterialApp(
      title: 'Regional Dish Explorer',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _hasSignedIn
          ? Scaffold(
              body: IndexedStack(
                index: _selectedIndex,
                children: destinations,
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
                    icon: Icon(Icons.person_outline),
                    selectedIcon: Icon(Icons.person),
                    label: 'Profile',
                  ),
                ],
              ),
            )
          : LoginScreen(
              onSignIn: () => setState(() => _hasSignedIn = true),
            ),
    );
  }
}
