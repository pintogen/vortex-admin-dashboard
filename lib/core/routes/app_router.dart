import 'package:go_router/go_router.dart';

import '../../presentation/auth/pages/login_page.dart';
import '../../presentation/dashboard/pages/dashboard_page.dart';
import '../../presentation/users/pages/users_page.dart';
import '../../presentation/analytics/pages/analytics_page.dart';
import '../../presentation/audit_logs/pages/audit_logs_page.dart';
import '../../presentation/notifications/pages/notifications_page.dart';
import '../../presentation/settings/pages/settings_page.dart';
import '../../presentation/profile/pages/profile_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),

    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardPage(),
    ),

    GoRoute(
      path: '/users',
      builder: (context, state) => const UsersPage(),
    ),

    GoRoute(
      path: '/analytics',
      builder: (context, state) => const AnalyticsPage(),
    ),

    GoRoute(
      path: '/audit-logs',
      builder: (context, state) => const AuditLogsPage(),
    ),

    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsPage(),
    ),

    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsPage(),
    ),

    GoRoute(
  path: '/profile',
  builder: (context, state) => const ProfilePage(),
),

  ],
);