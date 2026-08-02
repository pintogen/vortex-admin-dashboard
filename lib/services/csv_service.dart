import 'dart:convert';
import 'dart:js_interop';

import 'package:csv/csv.dart';
import 'package:web/web.dart' as web;

import '../data/models/user_model.dart';

class CsvService {
  static void exportUsers(List<UserModel> users) {
    final rows = <List<dynamic>>[
      ['Name', 'Email', 'Role', 'Status'],
    ];

    for (final user in users) {
      rows.add([
        user.name,
        user.email,
        user.role,
        user.status,
      ]);
    }

    final csv = const ListToCsvConverter().convert(rows);

    final bytes = utf8.encode(csv);

    final blob = web.Blob(
      [bytes.toJS].toJS,
      web.BlobPropertyBag(type: 'text/csv'),
    );

    final url = web.URL.createObjectURL(blob);

    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'users.csv'
      ..style.display = 'none';

    web.document.body?.append(anchor);

    anchor.click();

    anchor.remove();

    web.URL.revokeObjectURL(url);
  }
}