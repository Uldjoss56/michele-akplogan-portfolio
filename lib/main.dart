import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:portfolio_michele_akplogan/core/theme/theme.dart';
import 'package:portfolio_michele_akplogan/features/about_me/presentation/about_me_screen.dart';
import 'package:portfolio_michele_akplogan/features/contacts/presentation/contacts_screen.dart';
import 'package:portfolio_michele_akplogan/features/main/presentation/network_checking.dart';
import 'package:portfolio_michele_akplogan/features/portfolio/presentation/portfolio_screen.dart';
import 'package:portfolio_michele_akplogan/features/services/presentation/services_screen.dart';
import 'package:sizer/sizer.dart';
import 'package:url_strategy/url_strategy.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  setPathUrlStrategy();

  runApp(const ProviderScope(child: MainApp()));
}

final GoRouter _router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return NetworkChecking();
      },
    ),
    GoRoute(
      path: '/about_me',
      builder: (BuildContext context, GoRouterState state) {
        return AboutMeScreen();
      },
    ),
    GoRoute(
      path: '/services',
      builder: (BuildContext context, GoRouterState state) {
        return ServicesScreen();
      },
    ),
    GoRoute(
      path: '/contacts',
      builder: (BuildContext context, GoRouterState state) {
        return ContactsScreen();
      },
    ),
    GoRoute(
      path: '/portfolio',
      builder: (BuildContext context, GoRouterState state) {
        return PortfolioScreen();
      },
    ),
  ],
);

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<StatefulWidget> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final theme = CustomAppTheme.instance;

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp.router(
          themeMode: ThemeMode.light,
          theme: theme.lightTheme,
          darkTheme: theme.darkTheme,
          debugShowCheckedModeBanner: false,
          routerConfig: _router,
        );
      },
    );
  }
}
