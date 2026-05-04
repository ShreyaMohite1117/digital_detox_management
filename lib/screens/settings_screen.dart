import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'hide_apps_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController helpController = TextEditingController();

  /// 📧 OPEN ORIGINAL MAIL APP (EMAIL TEXT TAP)
  Future<void> openMailCompose() async {
    final Uri emailUri = Uri.parse('mailto:triptinaik17@gmail.com');

    try {
      await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open mail app"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  /// 📧 SUBMIT BUTTON → PREFILLED MAIL
  Future<void> sendHelpMail() async {
    final text = helpController.text.trim();

    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please write your query first")),
      );
      return;
    }

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'triptinaik17@gmail.com',
      queryParameters: {
        'subject': 'Digital Detox Help',
        'body': text,
      },
    );

    try {
      await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Mail app opened. Please tap SEND 📧"),
          backgroundColor: Colors.green,
        ),
      );

      helpController.clear();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Unable to open mail app"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [

          /// 🚫 HIDE APPS
          ListTile(
            leading: const Icon(Icons.visibility_off),
            title: const Text("Hide Apps"),
            subtitle: const Text("Hide apps from home screen"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HideAppsScreen(),
                ),
              );
            },
          ),

          const Divider(),

          /// ℹ️ APP INFO
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text("App Info"),
            subtitle: Text("Version 21.1.1"),
          ),

          const Divider(),

          /// ❓ GET HELP
          const Text(
            "Get Help",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          /// 📧 CLICKABLE EMAIL
          InkWell(
            onTap: openMailCompose,
            child: const Text(
              "triptinaik17@gmail.com",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.blue,
                decoration: TextDecoration.underline,
              ),
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller: helpController,
            maxLines: 4,
            decoration: const InputDecoration(
              hintText: "Write your query here...",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 12),

          ElevatedButton(
            onPressed: sendHelpMail,
            child: const Text("Submit"),
          ),
        ],
      ),
    );
  }
}