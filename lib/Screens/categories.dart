import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  final List<String> categories = [
    'Order Inquiries',
    'Product Issues',
    'Returns and Refunds',
    'Feedback and Suggestions',
    'Product Complaints',
    'Warranty Claims',
    'Account Issues',
    'Billing Issues',
    'General Questions about Product',
    'Service Availability',
    'Privacy Concerns',
    'Legal Action',
    'Subscription Issues',
    'Software Issues with App or Website',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Categories', style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.grey[850],
            margin: EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text(
                categories[index],
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
