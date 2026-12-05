import 'dart:async';

import 'package:e301_cinemapedia/presentation/screens/screens.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

class _AuthRefreshListenable extends ChangeNotifier {
  late final StreamSubscription<User?> _subscription;

  _AuthRefreshListenable() {
    _subscription = FirebaseAuth.instance.authStateChanges().listen((_) {
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final _authRefreshListenable = _AuthRefreshListenable();

final appRouter = GoRouter(
  initialLocation: '/auth',
  refreshListenable: _authRefreshListenable,
  redirect: (context, state) {
    final isPublicRoute =
        state.matchedLocation == '/auth' ||
        state.matchedLocation == '/login' ||
        state.matchedLocation == '/register';
    final isSignedIn = FirebaseAuth.instance.currentUser != null;

    if (!isSignedIn && !isPublicRoute) return '/auth';
    if (isSignedIn && isPublicRoute) return '/';
    return null;
  },
  routes: [
    GoRoute(
      path: '/auth',
      name: AuthGateScreen.name,
      builder: (context, state) => const AuthGateScreen(),
    ),
    GoRoute(
      path: '/login',
      name: 'login-screen',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: 'register-screen',
      builder: (context, state) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/profile',
      name: ProfileScreen.name,
      builder: (context, state) => const ProfileScreen(),
    ),
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/actor/:id',
      name: ActorScreen.name,
      builder: (context, state) {
        final actorId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return ActorScreen(actorId: actorId);
      },
    ),
    GoRoute(
      path: '/search',
      name: SearchScreen.name,
      builder: (context, state) => const SearchScreen(),
    ),
    GoRoute(
      path: '/suggestions',
      name: SuggestionsScreen.name,
      builder: (context, state) => const SuggestionsScreen(),
    ),
    GoRoute(
      path: '/categories',
      name: CategoriesScreen.name,
      builder: (context, state) => const CategoriesScreen(),
    ),
    GoRoute(
      path: '/category/:id',
      name: 'category-movies',
      builder: (context, state) {
        final genreId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return CategoryMoviesScreen(genreId: genreId);
      },
    ),
    GoRoute(
      path: '/tv-category/:id',
      name: 'category-tv-shows',
      builder: (context, state) {
        final genreId = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return CategoryTvShowsScreen(genreId: genreId);
      },
    ),
    GoRoute(
      path: '/favorites',
      name: FavoritesScreen.name,
      builder: (context, state) => const FavoritesScreen(),
    ),
    GoRoute(
      path: '/movie/:id',
      name: MovieScreen.name,
      builder: (context, state) {
        final movieId = state.pathParameters['id'] ?? 'no-id';
        return MovieScreen(movieId: movieId);
      },
    ),
    GoRoute(
      path: '/tv-shows',
      name: TvShowsScreen.name,
      builder: (context, state) => const TvShowsScreen(),
    ),
    GoRoute(
      path: '/tv-show/:id',
      name: TvShowScreen.name,
      builder: (context, state) {
        final tvShowId = state.pathParameters['id'] ?? 'no-id';
        return TvShowScreen(tvShowId: tvShowId);
      },
    ),
  ],
);
