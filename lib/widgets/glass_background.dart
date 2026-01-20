// import 'dart:ui';
// import 'package:flutter/material.dart';

// class GlassBackground extends StatelessWidget {
//   final Widget child;
//   const GlassBackground({super.key, required this.child});

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topCenter,
//               end: Alignment.bottomCenter,
//               colors: [
//                 Color(0xFF8EC5FC),
//                 Color(0xFF3F5EFB),
//               ],
//             ),
//           ),
//         ),
//         BackdropFilter(
//           filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
//           child: Container(color: Colors.white.withOpacity(0.05)),
//         ),
//         child,
//       ],
//     );
//   }
// }
