import 'package:flutter/material.dart';
import 'package:email_alerting_system/ml/email_model_handler.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final EmailModelHandler modelHandler = EmailModelHandler();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    modelHandler.loadModel().then((_) {
      setState(() => isLoading = false);
    });
  }

  Future<List<Map<String, dynamic>>> fetchEmailsAndClassify() async {
    // Dummy emails
    List<String> emails = [
      "urgent meeting offer",
      "hello from friend",
      "get free money now"
    ];

    List<Map<String, dynamic>> classifiedEmails = [];

    for (String email in emails) {
      int prediction = await modelHandler.classify(email);
      classifiedEmails.add({
        'email': email,
        'class': prediction,
      });
    }

    return classifiedEmails;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Hey Esther,',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                foreground: Paint()
                  ..shader = LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ).createShader(Rect.fromLTWH(0.0, 0.0, 200.0, 70.0)),
              ),
            ),
            SizedBox(height: 4),
            Text('Looking for Email Alerts?', style: TextStyle(fontSize: 14, color: Colors.white70)),
          ],
        ),
        centerTitle: true,
        actions: [
          CircleAvatar(backgroundImage: AssetImage('assets/user_avatar.png'), radius: 18),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () async {
                  List<Map<String, dynamic>> result = await fetchEmailsAndClassify();
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: Text('Emails Fetched'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: result.map((e) {
                          return Text("• ${e['email']} → Class ${e['class']}");
                        }).toList(),
                      ),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: Text('OK')),
                      ],
                    ),
                  );
                },
                child: Text('Fetch Emails'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                  minimumSize: Size(400, 60),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              // ... rest of your layout
            ],
          ),
        ),
      ),
    );
  }
}
