import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:login_dashboard/src/accounts/presentation/screens/account_overview_screen.dart';
import 'package:login_dashboard/src/accounts/presentation/screens/transaction_history_screen.dart';
import 'package:login_dashboard/src/app/auth_provider.dart';
import 'package:login_dashboard/src/auth/presentation/screens/login_screen.dart';
import 'package:login_dashboard/src/core/models/account.dart';
import 'package:login_dashboard/src/transfers/presentation/screens/fund_transfer_screen.dart';

class AppRouter {
  final AuthProvider authProvider;

  AppRouter({required this.authProvider});

  late final router = GoRouter(
    refreshListenable: authProvider,
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/accounts',
        builder: (context, state) => const AccountOverviewScreen(),
      ),
      GoRoute(
        path: '/transactions',
        builder: (context, state) {
          final account = state.extra as Account?;
          return TransactionHistoryScreen(account: account);
        },
      ),
      GoRoute(
        path: '/transfer',
        builder: (context, state) => const FundTransferScreen(),
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      final bool loggedIn = authProvider.value;
      final bool loggingIn = state.matchedLocation == '/';

      if (!loggedIn) {
        return loggingIn ? null : '/';
      }

      if (loggingIn) {
        return '/accounts';
      }

      return null;
    },
  );
}