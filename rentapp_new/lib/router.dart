
import 'package:go_router/go_router.dart';
import 'property_list_screen.dart';
import 'property_detail_screen.dart';
import 'dashboard_screen.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const PropertyListScreen(),
      routes: [
        GoRoute(
          path: 'property/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return PropertyDetailScreen(propertyId: id);
          },
        ),
        GoRoute(
          path: 'dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
      ],
    ),
  ],
);
