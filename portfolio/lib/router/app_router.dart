import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/profile_provider.dart';
import '../repositories/profile_repository.dart';
import '../screens/edit_profile_screen.dart';
import '../screens/portfolio_screen.dart';
import '../screens/sign_in_screen.dart';
import '../screens/sign_up_screen.dart';
import '../services/profile_service.dart';

class AppRouter {
  static GoRouter router(AuthProvider authProvider) => GoRouter(
    initialLocation: '/sign-in',
    refreshListenable: authProvider,
    redirect: (context, state) {
      final isAuthenticated = authProvider.isAuthenticated;
      final isAuthRoute = state.matchedLocation == '/sign-in' ||
          state.matchedLocation == '/sign-up';

      if (!isAuthenticated && !isAuthRoute) return '/sign-in';
      if (isAuthenticated && isAuthRoute) return '/portfolio';
      return null;
    },
    routes: [
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/sign-up',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/portfolio',
        builder: (context, state) {
          final repo = context.read<ProfileRepository>();
          final email = authProvider.email!;
          return ChangeNotifierProvider(
            create: (_) => ProfileProvider(
              service: ProfileService(repository: repo),
            )..loadProfile(email),
            child: const PortfolioScreen(),
          );
        },
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) {
          final repo = context.read<ProfileRepository>();
          final email = authProvider.email!;
          return ChangeNotifierProvider(
            create: (_) => ProfileProvider(
              service: ProfileService(repository: repo),
            )..loadProfile(email),
            child: const EditProfileScreen(),
          );
        },
      ),
    ],
  );
}
