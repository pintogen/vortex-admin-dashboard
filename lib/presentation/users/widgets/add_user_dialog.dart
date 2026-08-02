import 'package:flutter/material.dart';
import '../../../data/models/user_model.dart';
import 'package:provider/provider.dart';
import '../../../providers/activity_provider.dart';

class AddUserDialog extends StatefulWidget {
  final Function(UserModel) onSave;

  const AddUserDialog({
    super.key,
    required this.onSave,
  });

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  String role = 'Viewer';
  String status = 'Active';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add User'),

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
            if (nameController.text.isEmpty ||
                emailController.text.isEmpty) {
              return;
            }

context.read<ActivityProvider>().addActivity(
  'Added ${nameController.text}',
);

context.read<ActivityProvider>().addActivity(
  'Added ${nameController.text}',
);
            widget.onSave(
              UserModel(
                name: nameController.text,
                email: emailController.text,
                role: role,
                status: status,
              ),
            );

            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}