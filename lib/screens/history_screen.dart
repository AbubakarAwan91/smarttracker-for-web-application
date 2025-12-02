import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var p = context.watch<ActivityProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Activity History"),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: p.activities.length,
        itemBuilder: (_, index) {
          var a = p.activities[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              title: Text(
                "Location: ${a.latitude.toStringAsFixed(4)}, ${a.longitude.toStringAsFixed(4)}",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "Time: ${a.timestamp}",
                style: const TextStyle(color: Colors.black54),
              ),

              // Show image if exists
              trailing: a.imageBytes != null
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.memory(
                  a.imageBytes!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              )
                  : const Icon(Icons.photo, size: 40),
            ),
          );
        },
      ),
    );
  }
}
