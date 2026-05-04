import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

class TestSettingsScreen extends StatelessWidget {
  const TestSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Intent Test")),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            const intent = AndroidIntent(
              action: 'android.settings.SETTINGS',
            );
            await intent.launch();
          },
          child: const Text("OPEN ANDROID SETTINGS"),
        ),
      ),
    );
  }
}