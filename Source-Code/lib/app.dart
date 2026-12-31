import 'package:material_ui/material_ui.dart';

import 'screens/auth/login_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/global_search_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth/auth_service.dart';
import 'services/localization/localization_service.dart';
import 'theme/app_theme.dart';
import 'widgets/language_switcher.dart';

class RainWaterApp extends StatelessWidget {
  const RainWaterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Electra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const SplashScreen(
        nextScreen: OnboardingScreen(
          nextScreen: LoginScreen(nextScreen: MainShell()),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;
  final LocalizationService _localization = LocalizationService();

  @override
  void initState() {
    super.initState();
    _localization.loadLanguage();
  }

  @override
  void dispose() {
    _localization.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _localization,
      builder: (context, _) {
        final destinations = <Widget>[
          DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
          const CalculatorScreen(),
          const HistoryScreen(),
          const GuideScreen(),
          const ProfileScreen(loginNextScreen: MainShell()),
        ];

        return Scaffold(
          appBar: AppBar(
            title: Text(_localization.tr('app_title')),
            actions: [
              LanguageSwitcher(localization: _localization),
              IconButton(
                tooltip: _localization.tr('search'),
                icon: const Icon(Icons.search_rounded),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => const GlobalSearchScreen()),
                  );
                },
              ),
              IconButton(
                tooltip: _localization.tr('logout'),
                icon: const Icon(Icons.logout_rounded),
                onPressed: () async {
                  await AuthService().logout();
                  if (!context.mounted) return;
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute<void>(
                      builder: (_) => const LoginScreen(nextScreen: MainShell()),
                    ),
                    (_) => false,
                  );
                },
              ),
            ],
          ),
          body: IndexedStack(index: _selectedIndex, children: destinations),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) => setState(() => _selectedIndex = index),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.home_outlined),
                selectedIcon: const Icon(Icons.home),
                label: _localization.tr('home'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.miscellaneous_services_outlined),
                selectedIcon: const Icon(Icons.miscellaneous_services),
                label: _localization.tr('services'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.notifications_outlined),
                selectedIcon: const Icon(Icons.notifications),
                label: _localization.tr('updates'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu_book_outlined),
                selectedIcon: const Icon(Icons.menu_book),
                label: _localization.tr('guide'),
              ),
              NavigationDestination(
                icon: const Icon(Icons.person_outline),
                selectedIcon: const Icon(Icons.person),
                label: _localization.tr('profile'),
              ),
            ],
          ),
        );
      },
    );
  }
}
