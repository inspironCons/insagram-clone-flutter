import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:instagram_clone/features/auth/presentation/providers/auth_state_provider.dart';
import 'package:instagram_clone/features/auth/presentation/screens/login_screen.dart';
import 'package:instagram_clone/features/auth/presentation/screens/register_screen.dart';
import 'package:instagram_clone/features/feed/presentation/screens/camera_screen.dart'; // Import CameraScreen
import 'package:instagram_clone/features/feed/presentation/screens/create_post_screen.dart';
import 'package:instagram_clone/features/feed/presentation/screens/location_search_screen.dart'; // Import LocationSearchScreen

import '../../home/presentation/screens/main_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  // Memantau status auth. Jika berubah, GoRouter akan dibuat ulang (efektif untuk redirect global)
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/main', // Coba langsung ke main, redirect akan memblokir jika belum login
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/main',
        name: 'main',
        builder: (context, state) => const MainScreen(),
      ),
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(
        path: '/camera',
        name: 'camera',
        builder: (context, state) => const CameraScreen(),
      ),
      GoRoute(
        path: '/create_post',
        name: 'create_post',
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return CreatePostScreen(
            filePath: args['path'] as String,
            fileType: args['type'] as String,
          );
        },
      ),
      GoRoute(
        path: '/location_search',
        name: 'location_search',
        builder: (context, state) => const LocationSearchScreen(),
      ),
    ],
    redirect: (context, state) {
      // 1. Jika Auth State masih Loading/Error, tampilkan Splash atau tunggu
      if (authState.isLoading || authState.hasError) {
        return '/splash';
      }

      // 2. Ambil status login (true/false)
      final isLoggedIn = authState.value ?? false;

      // 3. Tentukan apakah user sedang di halaman login/register
      final isLoggingIn = state.uri.toString() == '/login';
      final isRegistering = state.uri.toString() == '/register';
      final isSplash = state.uri.toString() == '/splash';

      // 4. Logika Redirect
      if (!isLoggedIn) {
        // Jika belum login, dan BUKAN di halaman login/register, lempar ke login
        if (!isLoggingIn && !isRegistering) {
          return '/login';
        }
      } else {
        // Jika sudah login, dan user masih di login/register/splash, lempar ke main
        if (isLoggingIn || isRegistering || isSplash) {
          return '/main';
        }
      }

      return null; // Tidak ada redirect
    },
  );
});
