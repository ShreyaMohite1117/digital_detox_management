import 'package:flutter/material.dart';

class UsageNotificationScreen extends StatelessWidget {
  const UsageNotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Usage Alerts"),
      ),
      body: const Center(
        child: Text(
          "You will receive alerts when app usage\nreaches the set limits.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}