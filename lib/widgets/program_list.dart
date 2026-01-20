// import 'package:flutter/material.dart';

// class ProgramList extends StatelessWidget {
//   const ProgramList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.75),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [
//           BoxShadow(color: Colors.black26, blurRadius: 10),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 "Program Donasi",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               IconButton(
//                 icon: const Icon(Icons.add, color: Colors.blueAccent),
//                 onPressed: () {},
//               )
//             ],
//           ),
//           const Divider(),
//           ...["Nasi Berkah", "Kajian", "Santunan"].map(
//             (program) => ListTile(
//               title: Text(program),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: const [
//                   Icon(Icons.edit, size: 18),
//                   SizedBox(width: 8),
//                   Icon(Icons.delete, size: 18),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
