import 'package:flutter/material.dart';
import '../models/program_donasi.dart';
import '../donasi/detail_donasi_page.dart';

class DonasiCard extends StatelessWidget {
  final ProgramDonasi program;

  const DonasiCard({super.key, required this.program});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.15),
          border: Border.all(color: Colors.white24),
        ),
        child: ListTile(
          title: Text(
            program.nama,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            program.deskripsi,
            style: const TextStyle(color: Colors.white70),
          ),
          trailing: IconButton(
            icon: const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white,
              size: 16,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailDonasiPage(program: program),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
