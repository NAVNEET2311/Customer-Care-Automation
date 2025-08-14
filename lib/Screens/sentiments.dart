import 'package:flutter/material.dart';

class SentimentScreen extends StatefulWidget {
  @override
  _SentimentScreenState createState() => _SentimentScreenState();
}

class _SentimentScreenState extends State<SentimentScreen> {
  // late MLModelService _mlService;
  Map<String, List<String>> categorizedEmails = {
    'Positive': [],
    'Neutral': [],
    'Negative': [],
  };

  @override
  void initState() {
    super.initState();
    //_mlService = MLModelService();
    _loadModelAndCategorizeEmails();
  }

  // Example email list, ideally, this would come from your backend or API
  final List<String> emails = [
    "I love your product, it is amazing!",
    "The service was okay, but could be better.",
    "I am very disappointed with the support."
  ];

  // Load model and categorize emails
  Future<void> _loadModelAndCategorizeEmails() async {
    // await _mlService.loadModel();

    for (String email in emails) {
      //   String sentiment = await _mlService.predict(email);
      setState(() {
        //  categorizedEmails[sentiment]?.add(email);
      });
    }
  }

  @override
  void dispose() {
    //_mlService.closeModel(); // Close the model when done
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Categorized Emails")),
      body: ListView(
        children: categorizedEmails.entries.map((entry) {
          return ListTile(
            title: Text(entry.key),
            subtitle: Column(
              children: entry.value.map((email) {
                return ListTile(
                  title: Text(email, style: TextStyle(color: Colors.white)),
                );
              }).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}
