// import 'package:flutter/material.dart';
//
// class EmergencyUnlockScreen extends StatelessWidget {
//   const EmergencyUnlockScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Emergency Unlock")),
//
//       body: Center(
//         child: ElevatedButton(
//           onPressed: (){
//             ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text("Unlocked for 5 minutes"))
//             );
//           },
//           child: const Text("Unlock App for 5 Minutes"),
//         ),
//       ),
//     );
//   }
// }