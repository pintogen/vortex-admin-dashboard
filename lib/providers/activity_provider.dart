import 'package:flutter/material.dart';

import '../data/models/activity_model.dart';

class ActivityProvider extends ChangeNotifier {
  final List<ActivityModel> activities = [];

  void addActivity(String action) {
    activities.insert(
      0,
      ActivityModel(
        action: action,
        time: DateTime.now(),
      ),
    );

    notifyListeners();
  }
}