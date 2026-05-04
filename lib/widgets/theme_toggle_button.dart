// import 'package:flutter/material.dart';
// import '../theme/theme_controller.dart';
//
// class ThemeToggleButton extends StatelessWidget {
//   const ThemeToggleButton({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ValueListenableBuilder<bool>(
//       valueListenable: ThemeController.isDark,
//       builder: (context, isDark, _) {
//         return IconButton(
//           icon: Icon(
//             isDark ? Icons.dark_mode : Icons.light_mode,
//           ),
//           onPressed: ThemeController.toggleTheme,
//         );
//       },
//     );
//   }
// }