import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pages/home_page.dart';

// PROVIDERS
import 'provider/donasi_provider.dart';
import 'provider/transaksi_provider.dart';
import 'provider/admin_auth_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => DonasiProvider()),
        ChangeNotifierProvider(create: (_) => TransaksiProvider()),
        ChangeNotifierProvider(create: (_) => AdminAuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
