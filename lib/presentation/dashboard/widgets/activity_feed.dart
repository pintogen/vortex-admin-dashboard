import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/activity_provider.dart';

class ActivityFeed extends StatelessWidget {
  const ActivityFeed({super.key});

  @override
  Widget build(BuildContext context) {
    final activities =
        context.watch<ActivityProvider>().activities;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Activity Feed',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: activities.isEmpty
                  ? const Center(
                      child: Text(
                        'No activity yet',
                      ),
                    )
                  : ListView.builder(
                      itemCount:
                          activities.length,
                      itemBuilder:
                          (context, index) {
                        final activity =
                            activities[index];

                        return ListTile(
                          leading:
                              const CircleAvatar(
                            child: Icon(
                              Icons.history,
                            ),
                          ),
                          title: Text(
                            activity.action,
                          ),
                          subtitle: Text(
                            activity.time
                                .toString(),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}