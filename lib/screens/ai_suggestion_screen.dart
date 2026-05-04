import 'package:flutter/material.dart';

class AISuggestionScreen extends StatelessWidget {
  const AISuggestionScreen({super.key});

  String suggestion(int socialMinutes){

    if(socialMinutes > 120){
      return "You used social media too much today. Take a break.";
    }

    if(socialMinutes > 60){
      return "Try reducing social media usage tomorrow.";
    }

    return "Great focus today!";
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("AI Suggestions")),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            suggestion(90),
            style: const TextStyle(fontSize:20),
          ),
        ),
      ),
    );
  }
}