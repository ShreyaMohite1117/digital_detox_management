import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../widgets/theme_toggle_button.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() =>
      _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
  bool accepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Conditions"),

      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  '''
Welcome to the Digital Detox Management System.

Please read these Terms and Conditions carefully before using the application.

1. Purpose of the Application  
The Digital Detox app is designed to help users reduce excessive screen time, improve focus, and develop healthier digital habits. The app provides features that encourage mindful and responsible technology usage.

2. User Responsibility  
By using this app, you acknowledge that you are solely responsible for how you use the application. The app is intended for self-improvement purposes only and does not guarantee specific results.

3. Account and Data Usage  
User account information such as email and authentication credentials are securely managed using Firebase services. We do not sell, share, or misuse personal user data. Data is used only to provide core app functionality.

4. Privacy and Security  
We take reasonable measures to protect user data; however, no digital system is completely secure. By using this app, you agree that the developers are not liable for any data loss or unauthorized access beyond reasonable control.

5. App Limitations  
This application does not replace professional medical, psychological, or productivity advice. Users experiencing serious issues related to digital addiction or mental health should seek professional assistance.

6. Feature Updates and Changes  
Features of the app may be updated, modified, or removed over time to improve user experience. Continued use of the app after updates implies acceptance of these changes.

7. Termination of Access  
The developers reserve the right to restrict or terminate access to the application if misuse, abuse, or violation of these terms is detected.

8. Acceptance of Terms  
By proceeding, you confirm that you have read, understood, and agreed to all the above terms and conditions.

If you do not agree with any part of these terms, please discontinue the use of this application.
''',
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Checkbox(
                  value: accepted,
                  onChanged: (value) {
                    setState(() {
                      accepted = value ?? false;
                    });
                  },
                ),
                const Expanded(
                  child: Text(
                    "I have read and agree to the Terms & Conditions",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            ElevatedButton(
              onPressed: accepted
                  ? () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomeScreen(),
                  ),
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Continue",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}