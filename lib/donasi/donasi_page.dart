// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../widgets/glass_background.dart';
// // import '../widgets/header_section.dart';
// // import '../widgets/search_box.dart';
// import '../widgets/donasi_card.dart';
// import '../provider/donasi_provider.dart';

// class DonasiPage extends StatelessWidget {
//   const DonasiPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final donasiProvider = context.watch<DonasiProvider>();

//     return Scaffold(
//       body: GlassBackground(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               // const HeaderSection(),
//               // const SearchBox(),
//               const SizedBox(height: 6),

//               /// === LIST PROGRAM DARI ADMIN ===
//               if (donasiProvider.programList.isEmpty)
//                 const Padding(
//                   padding: EdgeInsets.all(20),
//                   child: Text(
//                     "Belum ada program donasi",
//                     style: TextStyle(color: Colors.white70),
//                   ),
//                 )
//               else
//                 ...donasiProvider.programList.map(
//                   (program) => DonasiCard(program: program),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
