import 'package:go_router/go_router.dart';
import '../features/pandits/screens/pandit_directory_screen.dart';
import '../features/pandits/screens/pandit_profile_screen.dart';
import '../features/mantras/screens/mantra_library_screen.dart';
import '../features/mantras/screens/mantra_category_screen.dart';
import '../features/mantras/screens/mantra_player_screen.dart';
import '../features/booking/screens/booking_confirmation_screen.dart';
import '../features/booking/screens/my_bookings_screen.dart';
import 'main_scaffold.dart';

class AppRoutes {
  static const pandits = '/pandits';
  static const panditProfile = '/pandits/:id';
  static const mantras = '/mantras';
  static const mantraCategory = '/mantras/category';
  static const mantraPlayer = '/mantras/play/:id';
  static const bookingConfirmation = '/booking-confirmation';
  static const myBookings = '/my-bookings';

  static String panditProfilePath(String id) => '/pandits/$id';
  static String mantraPlayerPath(String id) => '/mantras/play/$id';
  static const mantraCategoryPath = '/mantras/category';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.pandits,
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.pandits,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: PanditDirectoryScreen()),
        ),
        GoRoute(
          path: AppRoutes.mantras,
          pageBuilder: (context, state) =>
              const NoTransitionPage(child: MantraLibraryScreen()),
        ),
      ],
    ),
    GoRoute(
      path: AppRoutes.panditProfile,
      builder: (context, state) =>
          PanditProfileScreen(panditId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: AppRoutes.mantraCategory,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return MantraCategoryScreen(
          categoryId: extra['categoryId'] as String,
          categoryName: extra['categoryName'] as String,
        );
      },
    ),
    GoRoute(
      path: AppRoutes.mantraPlayer,
      builder: (context, state) =>
          MantraPlayerScreen(mantraId: state.pathParameters['id']!),
    ),
    GoRoute(
      path: AppRoutes.bookingConfirmation,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return BookingConfirmationScreen(bookingData: extra);
      },
    ),
    GoRoute(
      path: AppRoutes.myBookings,
      builder: (context, state) => const MyBookingsScreen(),
    ),
  ],
);
