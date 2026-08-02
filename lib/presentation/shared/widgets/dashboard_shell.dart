import 'package:flutter/material.dart';

import 'app_sidebar.dart';
import 'app_topbar.dart';

class DashboardShell extends StatelessWidget {
  final Widget child;

  const DashboardShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AppSidebar(),

          Expanded(
            child: Column(
              children: [
                const AppTopBar(),

                Expanded(
                  child: child,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}