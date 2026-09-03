import 'package:go_router/go_router.dart';

import '../../core/services/local_storage_service.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/screens/food_log_page.dart';
import '../../features/setup/account_setup_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: LocalStorageService.getBool('isSetupComplete') == true ? '/home' : '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const AccountSetupScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/food-logs',
      builder: (context, state) => const FoodLogPage(),
    ),
  ],
);
