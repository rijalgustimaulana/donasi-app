// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../admin/admin_page.dart';
// import '../auth/admin_login_page.dart';
// import '../donasi/donasi_page.dart';
// import '../provider/admin_auth_provider.dart';
// import 'bill_validator_page.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final adminAuth = context.watch<AdminAuthProvider>();

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("SELAMAT DATANG PARA DONATUR!"),
//         titleTextStyle: TextStyle(
//           color: const Color.fromARGB(255, 53, 123, 236),
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           shadows: [
//             Shadow(
//               blurRadius: 4,
//               color: Colors.black.withOpacity(0.25),
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             /// ===== ADMIN PAGE (PROTECTED) =====
//             ElevatedButton(
//               child: const Text("ADMIN PAGE"),
//               onPressed: () {
//                 if (adminAuth.isLoggedIn) {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const AdminPage()),
//                   );
//                 } else {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const AdminLoginPage()),
//                   );
//                 }
//               },
//             ),

//             const SizedBox(height: 12),

//             /// ===== BILL VALIDATOR PAGE =====
//             ElevatedButton(
//               child: const Text("BILL VALIDATOR PAGE"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const BillValidatorPage()),
//                 );
//               },
//             ),

//             const SizedBox(height: 12),

//             /// ===== DONASI PAGE =====
//             ElevatedButton(
//               child: const Text("DONASI PAGE"),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const DonasiPage()),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
