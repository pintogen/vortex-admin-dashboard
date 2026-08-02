import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Account',

      child: Row(
        children: const [
          CircleAvatar(
            radius: 18,
            child: Icon(Icons.person),
          ),
          SizedBox(width: 10),
          Text(
            'Admin',
            style: TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          Icon(Icons.arrow_drop_down),
        ],
      ),

      onSelected: (value) {
        switch (value) {
          case 'profile':
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Profile coming soon'),
              ),
            );
            break;

          case 'settings':
            context.go('/settings');
            break;

          case 'logout':
            context.go('/login');
            break;
        }
      },

      itemBuilder: (_) => const [
        PopupMenuItem(
          value: 'profile',
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text('My Profile'),
          ),
        ),

        PopupMenuItem(
          value: 'settings',
          child: ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
          ),
        ),

        PopupMenuItem(
          value: 'logout',
          child: ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
          ),
        ),
      ],
    );
  }
}