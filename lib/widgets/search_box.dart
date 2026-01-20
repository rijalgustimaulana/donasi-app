// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class SearchBox extends StatelessWidget {
//   const SearchBox({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(20, 15, 20, 8),
//       padding: const EdgeInsets.symmetric(horizontal: 14),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.85),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(blurRadius: 12, color: Colors.black26),
//         ],
//       ),
//       child: TextField(
//         decoration: InputDecoration(
//           hintText: "Cari program donasi",
//           border: InputBorder.none,
//           prefixIcon: Padding(
//             padding: const EdgeInsets.all(12),
//             child: SvgPicture.asset(
//               'assets/icons/Search.svg',
//               width: 16,
//               colorFilter:
//                   const ColorFilter.mode(Colors.grey, BlendMode.srcIn),
//             ),
//           ),
//           suffixIcon: Icon(Icons.tune, color: Colors.blueAccent),
//         ),
//       ),
//     );
//   }
// }
