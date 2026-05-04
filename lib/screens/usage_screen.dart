// // import 'package:flutter/material.dart';
// //
// // class UsageScreen extends StatelessWidget {
// //   const UsageScreen({super.key});
// //
// //   Widget featureCard(
// //       String title, IconData icon, VoidCallback onTap) {
// //     return Card(
// //       elevation: 3,
// //       shape: RoundedRectangleBorder(
// //           borderRadius: BorderRadius.circular(14)),
// //       child: ListTile(
// //         leading: Icon(icon, size: 28),
// //         title: Text(title,
// //             style: const TextStyle(
// //                 fontWeight: FontWeight.w600)),
// //         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
// //         onTap: onTap,
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text("Usage Dashboard"),
// //         centerTitle: true,
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(12),
// //         child: ListView(
// //           children: [
// //
// //             featureCard(
// //                 "Focus Mode",
// //                 Icons.block,
// //                     () => Navigator.pushNamed(context, "/focus")),
// //
// //             featureCard(
// //                 "Screen Time Analytics",
// //                 Icons.bar_chart,
// //                     () => Navigator.pushNamed(context, "/analytics")),
// //
// //             featureCard(
// //                 "Focus Streak",
// //                 Icons.local_fire_department,
// //                     () => Navigator.pushNamed(context, "/streak")),
// //
// //             featureCard(
// //                 "AI Suggestions",
// //                 Icons.psychology,
// //                     () => Navigator.pushNamed(context, "/ai")),
// //
// //             featureCard(
// //                 "Break Reminder",
// //                 Icons.free_breakfast,
// //                     () => Navigator.pushNamed(context, "/break")),
// //
// //             featureCard(
// //                 "Emergency Unlock",
// //                 Icons.lock_open,
// //                     () => Navigator.pushNamed(context, "/unlock")),
// //
// //             featureCard(
// //                 "Bedtime Lock",
// //                 Icons.nightlight_round,
// //                     () => Navigator.pushNamed(context, "/bedtime")),
// //
// //             featureCard(
// //                 "Focus Score",
// //                 Icons.star,
// //                     () => Navigator.pushNamed(context, "/score")),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// import 'package:flutter/material.dart';
//
// class UsageScreen extends StatelessWidget {
//   const UsageScreen({super.key});
//
//   Widget featureCard(
//       BuildContext context,
//       String title,
//       IconData icon,
//       String route,
//       Color color,
//       ) {
//     return InkWell(
//       borderRadius: BorderRadius.circular(16),
//       onTap: () {
//         Navigator.pushNamed(context, route);
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: color,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//
//             Icon(
//               icon,
//               size: 40,
//               color: Colors.white,
//             ),
//
//             const SizedBox(height: 10),
//
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold,
//               ),
//             )
//
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Usage Dashboard"),
//         centerTitle: true,
//       ),
//
//       body: Padding(
//         padding: const EdgeInsets.all(12),
//
//         child: GridView.count(
//           crossAxisCount: 2,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//           childAspectRatio: 1.1,
//
//           children: [
//
//             featureCard(
//                 context,
//                 "Focus Mode",
//                 Icons.timer,
//                 "/focus",
//                 Colors.deepPurple),
//
//             featureCard(
//                 context,
//                 "Usage Analytics",
//                 Icons.bar_chart,
//                 "/analytics",
//                 Colors.blue),
//
//             featureCard(
//                 context,
//                 "Focus Streak",
//                 Icons.local_fire_department,
//                 "/streak",
//                 Colors.orange),
//
//             featureCard(
//                 context,
//                 "AI Suggestions",
//                 Icons.psychology,
//                 "/ai",
//                 Colors.green),
//
//             featureCard(
//                 context,
//                 "Break Reminder",
//                 Icons.free_breakfast,
//                 "/break",
//                 Colors.teal),
//
//             featureCard(
//                 context,
//                 "Emergency Unlock",
//                 Icons.lock_open,
//                 "/unlock",
//                 Colors.redAccent),
//
//             featureCard(
//                 context,
//                 "Bedtime Lock",
//                 Icons.nightlight_round,
//                 "/bedtime",
//                 Colors.indigo),
//
//             featureCard(
//                 context,
//                 "Focus Score",
//                 Icons.star,
//                 "/score",
//                 Colors.pink),
//
//
//           ],
//         ),
//       ),
//     );
//   }
// }

