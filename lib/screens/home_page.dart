// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// import '../services/pinned_store.dart';
// import 'favourite_page.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   final apps = ["Chrome", "WhatsApp", "YouTube", "Instagram"];
//   List<String> pinned = [];
//
//   @override
//   void initState() {
//     super.initState();
//     loadPinned();
//   }
//
//   Future<void> loadPinned() async {
//     pinned = await PinnedStore.getPinned();
//     setState(() {});
//   }
//
//   Future<void> onPinTap(String name) async {
//     await PinnedStore.togglePin(name);
//     loadPinned();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Home"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.star),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (_) => const FavouritePage(),
//                 ),
//               );
//             },
//           )
//         ],
//       ),
//       body: ListView(
//         children: apps.map((app) {
//           final isPinned = pinned.contains(app);
//
//           return ListTile(
//             title: Text(app),
//             trailing: IconButton(
//               icon: Icon(
//                 Icons.push_pin,
//                 color: isPinned ? Colors.red : Colors.black,
//               ),
//               onPressed: () => onPinTap(app),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }
// }