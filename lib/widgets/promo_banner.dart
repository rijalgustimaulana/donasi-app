// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class PromoBanner extends StatefulWidget {
//   const PromoBanner({super.key});

//   @override
//   State<PromoBanner> createState() => _PromoBannerState();
// }

// class _PromoBannerState extends State<PromoBanner> {
//   bool hovering = false;

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       onEnter: (_) => setState(() => hovering = true),
//       onExit: (_) => setState(() => hovering = false),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 220),
//         transform: hovering ? (Matrix4.identity()..scale(1.02)) : Matrix4.identity(),
//         margin: const EdgeInsets.symmetric(vertical: 4),
//         padding: const EdgeInsets.all(18),
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(colors: [Color(0xFF6DC8F3), Color(0xFF73A1F9)]),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 18, offset: const Offset(0,6))],
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Text('Program Bedah Masjid',
//                       style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
//                   SizedBox(height: 6),
//                   Text('Dapatkan pahala jariyah 🙌', style: TextStyle(color: Colors.white70)),
//                 ],
//               ),
//             ),
//             // icon (use svg if you have)
//             Container(
//               width: 56,
//               height: 56,
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.18),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Center(
//                 // replace with SvgPicture.asset('assets/icons/mosque.svg') if available
//                 child: SvgPicture.string(
//                   '''
// <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
// <path d="M3 11C3 9 6 7 12 7C18 7 21 9 21 11V18C21 19 20 20 19 20H5C4 20 3 19 3 18V11Z" stroke="white" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
// <path d="M12 3V7" stroke="white" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
// </svg>
// ''',
//                   width: 28,
//                   height: 28,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
