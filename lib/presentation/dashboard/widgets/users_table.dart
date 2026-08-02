import 'package:flutter/material.dart';

class UsersTable extends StatelessWidget {
  const UsersTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: DataTable(
        columns: const [
          DataColumn(label: Text('User')),
          DataColumn(label: Text('Role')),
          DataColumn(label: Text('Status')),
        ],
        rows: const [
          DataRow(
            cells: [
              DataCell(Text('John Doe')),
              DataCell(Text('Admin')),
              DataCell(Text('Active')),
            ],
          ),
          DataRow(
            cells: [
              DataCell(Text('Sarah Lee')),
              DataCell(Text('Manager')),
              DataCell(Text('Active')),
            ],
          ),
        ],
      ),
    );
  }
}