import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import '../provider/donasi_provider.dart';
import '../provider/transaksi_provider.dart';
import '../provider/admin_auth_provider.dart';

import '../models/transaksi_donasi.dart';

import '../screens/transaksi_screen.dart';
import 'program_form.dart';
import 'laporan_page.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final donasiProvider = context.watch<DonasiProvider>();
    final transaksiProvider = context.watch<TransaksiProvider>();
    final authProvider = context.read<AdminAuthProvider>();

    final programs = donasiProvider.programList;
    final transaksi = transaksiProvider.transaksiList;

    final now = DateTime.now();

    // ===== HITUNG SUMMARY =====
    final totalTransaksi = transaksi.length;

    final totalHariIni = transaksi
        .where((t) =>
            t.waktu.year == now.year &&
            t.waktu.month == now.month &&
            t.waktu.day == now.day)
        .fold<int>(0, (sum, t) => sum + t.nominal);

    final totalBulanIni = transaksi
        .where((t) => t.waktu.year == now.year && t.waktu.month == now.month)
        .fold<int>(0, (sum, t) => sum + t.nominal);

    final rataRata =
        totalTransaksi == 0 ? 0 : totalBulanIni ~/ totalTransaksi;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Takmir"),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: "Tambah Program Donasi",
            icon: const Icon(Icons.add),
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => const ProgramForm(),
              );
            },
          ),
          IconButton(
            tooltip: "Logout",
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== SUMMARY =====
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: [
                _summaryCard("Donasi Hari Ini", "Rp $totalHariIni"),
                _summaryCard("Donasi Bulan Ini", "Rp $totalBulanIni"),
                _summaryCard("Total Transaksi", totalTransaksi.toString()),
                _summaryCard("Rata-rata Donasi", "Rp $rataRata"),
              ],
            ),

            const SizedBox(height: 24),

            // ===== CHART =====
            const Text(
              "Frekuensi Donasi (7 Hari Terakhir)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 220,
              child: BarChart(_buildBarChart(transaksi)),
            ),

            const SizedBox(height: 24),

            // ===== NAVIGASI =====
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _menuButton(
                  context,
                  label: "Transaksi",
                  icon: Icons.receipt_long,
                  page: TransaksiScreen(transaksiList: transaksi),
                ),
                _menuButton(
                  context,
                  label: "Laporan",
                  icon: Icons.bar_chart,
                  page: const LaporanPage(),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ===== LIST PROGRAM =====
            const Text(
              "Program Donasi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            programs.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text("Belum ada program donasi"),
                    ),
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: programs.length,
                    itemBuilder: (context, index) {
                      final program = programs[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          title: Text(program.nama),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(program.deskripsi),
                              const SizedBox(height: 4),
                              Text(
                                "Target: Rp ${program.targetDana}",
                                style: const TextStyle(fontSize: 12),
                              ),
                              Text(
                                "Terkumpul: Rp ${program.totalTerkumpul}",
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: "Edit",
                                icon: const Icon(Icons.edit,
                                    color: Colors.blue),
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) =>
                                        ProgramForm(program: program),
                                  );
                                },
                              ),
                              IconButton(
                                tooltip: "Hapus",
                                icon: const Icon(Icons.delete,
                                    color: Colors.red),
                                onPressed: () {
                                  donasiProvider.hapusProgram(program.id);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }

  // =======================
  Widget _summaryCard(String title, String value) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =======================
  BarChartData _buildBarChart(List<TransaksiDonasi> transaksi) {
    final now = DateTime.now();
    final Map<int, int> data = {for (int i = 0; i < 7; i++) i: 0};

    for (var t in transaksi) {
      final diff = now.difference(t.waktu).inDays;
      if (diff >= 0 && diff < 7) {
        data[6 - diff] = (data[6 - diff] ?? 0) + 1;
      }
    }

    return BarChartData(
      barGroups: data.entries
          .map(
            (e) => BarChartGroupData(
              x: e.key,
              barRods: [
                BarChartRodData(
                  toY: e.value.toDouble(),
                  width: 16,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          )
          .toList(),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
    );
  }

  // =======================
  Widget _menuButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required Widget page,
  }) {
    return ElevatedButton.icon(
      icon: Icon(icon),
      label: Text(label),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}
