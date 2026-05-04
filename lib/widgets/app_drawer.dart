// import 'package:flutter/material.dart';
//
// class AppDrawer extends StatelessWidget {
//   final ValueChanged<int> onItemSelected;
//   final int selectedIndex;
//
//   const AppDrawer({
//     super.key,
//     required this.onItemSelected,
//     required this.selectedIndex,
//   });
//
//   Widget _drawerItem(
//       BuildContext context,
//       IconData icon,
//       String title,
//       int index, {
//         String? badge,
//       }) {
//     final bool selected = selectedIndex == index;
//
//     return ListTile(
//       leading: Icon(
//         icon,
//         color: selected
//             ? Theme.of(context).colorScheme.primary
//             : Colors.grey,
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//           fontWeight: selected ? FontWeight.bold : FontWeight.normal,
//           color: selected
//               ? Theme.of(context).colorScheme.primary
//               : Colors.black,
//         ),
//       ),
//       trailing: badge != null
//           ? Container(
//         padding:
//         const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//         decoration: BoxDecoration(
//           color: Theme.of(context).colorScheme.primary,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Text(
//           badge,
//           style: const TextStyle(color: Colors.white, fontSize: 12),
//         ),
//       )
//           : null,
//       onTap: () {
//         Navigator.pop(context);     // ✅ close drawer first
//         onItemSelected(index);      // ✅ notify HomeScreen
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               // 🔹 HEADER
//               ListTile(
//                 leading: CircleAvatar(
//                   backgroundColor:
//                   Theme.of(context).colorScheme.primary,
//                   child: const Icon(Icons.check, color: Colors.white),
//                 ),
//                 title: const Text(
//                   "StayFree",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//                 subtitle: const Text("Follow us!"),
//               ),
//
//               const Divider(),
//
//               _drawerItem(context, Icons.home, "Home", 0),
//               _drawerItem(context, Icons.timer, "Usage Limits", 1),
//               _drawerItem(context, Icons.grid_view, "In-App Blocking", 2),
//               _drawerItem(context, Icons.mail, "Inbox Cleaning", 3, badge: "New"),
//               _drawerItem(context, Icons.notifications, "Usage Notifications", 4),
//
//               const Divider(),
//
//               _drawerItem(context, Icons.emoji_events, "Level", 5),
//               _drawerItem(context, Icons.public, "Global Usage Stats", 6),
//               _drawerItem(context, Icons.group, "My Friends", 7),
//               _drawerItem(
//                   context, Icons.desktop_windows, "StayFree for Desktop", 8),
//
//               const Divider(),
//
//               _drawerItem(context, Icons.category, "Categories", 9),
//               _drawerItem(context, Icons.settings, "Settings", 10),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }