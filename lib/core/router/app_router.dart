import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/menu/presentation/pages/menu_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/orders/presentation/pages/token_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/admin/presentation/pages/admin_login_page.dart';
import '../../features/admin/presentation/pages/admin_dashboard_page.dart';
import '../../features/admin/presentation/pages/admin_orders_page.dart';
import '../../features/admin/presentation/pages/admin_menu_page.dart';
import '../../features/admin/presentation/pages/admin_add_item_page.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../widgets/main_scaffold.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      final isAuthenticated = authState.valueOrNull != null;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';
      final isAdminRoute = state.matchedLocation.startsWith('/admin');

      // Allow admin routes without student auth
      if (isAdminRoute) return null;

      if (!isAuthenticated && !isAuthRoute) {
        return '/login?redirect=${state.matchedLocation}';
      }
      if (isAuthenticated && isAuthRoute) {
        return '/home';
      }
      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),

      // Main Student Routes (with bottom nav)
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/menu',
            name: 'menu',
            builder: (context, state) {
              final category = state.uri.queryParameters['category'];
              return MenuPage(initialCategory: category);
            },
          ),
          GoRoute(
            path: '/cart',
            name: 'cart',
            builder: (context, state) => const CartPage(),
          ),
          GoRoute(
            path: '/orders',
            name: 'orders',
            builder: (context, state) => const OrdersPage(),
          ),
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),

      // Token page (full screen, no nav)
      GoRoute(
        path: '/token/:orderId',
        name: 'token',
        builder: (context, state) => TokenPage(
          orderId: state.pathParameters['orderId']!,
        ),
      ),

      // Admin Routes
      GoRoute(
        path: '/admin/login',
        name: 'adminLogin',
        builder: (context, state) => const AdminLoginPage(),
      ),
      GoRoute(
        path: '/admin',
        name: 'adminDashboard',
        builder: (context, state) => const AdminDashboardPage(),
        routes: [
          GoRoute(
            path: 'orders',
            name: 'adminOrders',
            builder: (context, state) => const AdminOrdersPage(),
          ),
          GoRoute(
            path: 'menu',
            name: 'adminMenu',
            builder: (context, state) => const AdminMenuPage(),
          ),
          GoRoute(
            path: 'menu/add',
            name: 'adminAddItem',
            builder: (context, state) => const AdminAddItemPage(),
          ),
          GoRoute(
            path: 'menu/edit/:itemId',
            name: 'adminEditItem',
            builder: (context, state) => AdminAddItemPage(
              itemId: state.pathParameters['itemId'],
            ),
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.error}'),
      ),
    ),
  );
}
