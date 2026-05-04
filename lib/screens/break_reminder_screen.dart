// import 'dart:async';
// import 'package:flutter/material.dart';
//
// class BreakReminderScreen extends StatefulWidget {
//   const BreakReminderScreen({super.key});
//
//   @override
//   State<BreakReminderScreen> createState() => _BreakReminderScreenState();
// }
//
// class _BreakReminderScreenState extends State<BreakReminderScreen> {
//
//   Timer? timer;
//
//   void startReminder(){
//
//     timer = Timer.periodic(const Duration(minutes:30), (t){
//
//       ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Take a short break"))
//       );
//
//     });
//
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Break Reminder")),
//
//       body: Center(
//         child: ElevatedButton(
//           onPressed: startReminder,
//           child: const Text("Start Break Reminder"),
//         ),
//       ),
//     );
//   }
// }