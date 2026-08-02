import 'package:flutter/material.dart';

import '../../shared/widgets/dashboard_shell.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DashboardShell(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SizedBox(
            width: 700,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 60,
                      child: Icon(
                        Icons.person,
                        size: 60,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Ipadeola Adeniyi',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Administrator',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey.shade600,
                      ),
                    ),

                    const SizedBox(height: 40),

                    const Divider(),

                    _infoTile(
                      Icons.email,
                      'Email',
                      'admin@vortexadmin.com',
                    ),

                    _infoTile(
                      Icons.phone,
                      'Phone',
                      '+234 800 000 0000',
                    ),

                    _infoTile(
                      Icons.badge,
                      'Role',
                      'Super Administrator',
                    ),

                    _infoTile(
                      Icons.access_time,
                      'Last Login',
                      'Today • 09:30 AM',
                    ),

                    const SizedBox(height: 35),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.edit),
                          label: const Text('Edit Profile'),
                        ),

                        const SizedBox(width: 16),

                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.lock),
                          label: const Text('Change Password'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(
    IconData icon,
    String title,
    String value,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(value),
    );
  }
}