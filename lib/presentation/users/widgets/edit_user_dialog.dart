import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/models/user_model.dart';
import '../../../providers/activity_provider.dart';
import '../../../providers/user_provider.dart';

class EditUserDialog extends StatefulWidget {
  final UserModel user;

  const EditUserDialog({
    super.key,
    required this.user,
  });

  @override
  State<EditUserDialog> createState() =>
      _EditUserDialogState();
}

class _EditUserDialogState
    extends State<EditUserDialog> {
  late TextEditingController nameController;
  late TextEditingController emailController;

  String role = 'Viewer';
  String status = 'Active';

  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(text: widget.user.name);

    emailController =
        TextEditingController(text: widget.user.email);

    role = widget.user.role;
    status = widget.user.status;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit User'),

      content: SizedBox(
        width: 450,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: role,
              decoration: const InputDecoration(
                labelText: 'Role',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Admin',
                  child: Text('Admin'),
                ),
                DropdownMenuItem(
                  value: 'Manager',
                  child: Text('Manager'),
                ),
                DropdownMenuItem(
                  value: 'Editor',
                  child: Text('Editor'),
                ),
                DropdownMenuItem(
                  value: 'Support',
                  child: Text('Support'),
                ),
                DropdownMenuItem(
                  value: 'Viewer',
                  child: Text('Viewer'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  role = value!;
                });
              },
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              initialValue: status,
              decoration: const InputDecoration(
                labelText: 'Status',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Active',
                  child: Text('Active'),
                ),
                DropdownMenuItem(
                  value: 'Inactive',
                  child: Text('Inactive'),
                ),
                DropdownMenuItem(
                  value: 'Pending',
                  child: Text('Pending'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  status = value!;
                });
              },
            ),
          ],
        ),
      ),

      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),

        ElevatedButton(
          onPressed: () {
            final updatedUser = UserModel(
              name: nameController.text,
              email: emailController.text,
              role: role,
              status: status,
            );

            context
                .read<ActivityProvider>()
                .addActivity(
                  'Updated ${nameController.text}',
                );


context.read<ActivityProvider>().addActivity(
  'Updated ${nameController.text}',
);

            context
                .read<UserProvider>()
                .updateUser(
                  widget.user,
                  updatedUser,
                );

            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}