import 'package:flutter/material.dart';

class UrgencyScreen extends StatelessWidget {
  final List<String> urgencyLevels = [
    'Low Priority',
    'High Priority',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Urgency', style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: urgencyLevels.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.grey[850],
            margin: EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                urgencyLevels[index],
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
