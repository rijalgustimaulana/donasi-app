import 'package:flutter/material.dart';

class MoneyDisplay extends StatelessWidget {
  final int total;

  const MoneyDisplay({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Total Donasi",
          style: TextStyle(
            color: Colors.white70,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Rp $total",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 42,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
