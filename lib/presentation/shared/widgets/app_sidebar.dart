import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppSidebar extends StatelessWidget {
  const AppSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = GoRouterState.of(context).uri.path;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: 260,
      color: isDark
          ? const Color(0xFF111827)
          : const Color(0xFF0F172A),
      child: Column(
        children: [
          const SizedBox(height: 25),

          CircleAvatar(
            radius: 32,
            backgroundColor: theme.colorScheme.surface,
            child: const Icon(
              Icons.dashboard_customize,
              size: 36,
              color: Color(0xFF2563EB),
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "VortexAdmin",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            "Enterprise Dashboard",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 30),

          _menuItem(
            context,
            title: "Dashboard",
            icon: Icons.dashboard,
            route: "/",
            selected: currentRoute == "/",
          ),

          _menuItem(
            context,
            title: "Users",
            icon: Icons.people,
            route: "/users",
            selected: currentRoute == "/users",
          ),

          _menuItem(
            context,
            title: "Analytics",
            icon: Icons.analytics,
            route: "/analytics",
            selected: currentRoute == "/analytics",
          ),

          _menuItem(
            context,
            title: "Audit Logs",
            icon: Icons.history,
            route: "/audit-logs",
            selected: currentRoute == "/audit-logs",
          ),

          _menuItem(
            context,
            title: "Notifications",
            icon: Icons.notifications,
            route: "/notifications",
            selected: currentRoute == "/notifications",
          ),

          _menuItem(
            context,
            title: "Settings",
            icon: Icons.settings,
            route: "/settings",
            selected: currentRoute == "/settings",
          ),

          const Spacer(),

          const Divider(
            color: Colors.white24,
          ),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  "VortexAdmin v1.0.0",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "© 2026",
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _menuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required String route,
    required bool selected,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 4,
      ),
      child: ListTile(
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  selected: selected,
  selectedTileColor: Colors.blue.withValues(alpha: 0.25),
  leading: Icon(
    icon,
    color: Colors.white,
  ),
  title: Text(
    title,
    style: const TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w500,
    ),
  ),
  onTap: () => context.go(route),
),
    );
  }
}