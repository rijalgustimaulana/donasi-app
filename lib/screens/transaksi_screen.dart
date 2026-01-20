import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/transaksi_donasi.dart';

class TransaksiScreen extends StatelessWidget {
  final List<TransaksiDonasi> transaksiList;

  const TransaksiScreen({super.key, required this.transaksiList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard Transaksi Donasi")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBarDonasiPerHari(),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: _buildPieJenisHari()),
                const SizedBox(width: 12),
                Expanded(child: _buildPiePeriode()),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              "Detail Transaksi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildTransaksiList(),
          ],
        ),
      ),
    );
  }

  /// ================= BAR CHART =================
  Widget _buildBarDonasiPerHari() {
    final Map<String, int> totalPerHari = {};

    for (var t in transaksiList) {
      totalPerHari[t.hari] =
          (totalPerHari[t.hari] ?? 0) + t.nominal;
    }

    final hariList = totalPerHari.keys.toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Total Donasi per Hari",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  barGroups: List.generate(hariList.length, (i) {
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: totalPerHari[hariList[i]]!.toDouble(),
                          width: 18,
                        )
                      ],
                    );
                  }),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Text(hariList[value.toInt()]);
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= PIE JENIS HARI =================
  Widget _buildPieJenisHari() {
    final jumatan =
        transaksiList.where((t) => t.jenisHari == "Jum'at").length;
    final biasa = transaksiList.length - jumatan;

    return _pieCard(
      title: "Jum'at vs Biasa",
      values: {
        "Jum'at": jumatan.toDouble(),
        "Biasa": biasa.toDouble(),
      },
    );
  }

  /// ================= PIE PERIODE =================
  Widget _buildPiePeriode() {
    final ramadhan = transaksiList
        .where((t) => t.periodeKhusus == "Ramadhan")
        .length;
    final non = transaksiList.length - ramadhan;

    return _pieCard(
      title: "Ramadhan vs Non",
      values: {
        "Ramadhan": ramadhan.toDouble(),
        "Non": non.toDouble(),
      },
    );
  }

  Widget _pieCard({
    required String title,
    required Map<String, double> values,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: PieChart(
                PieChartData(
                  sections: values.entries.map((e) {
                    return PieChartSectionData(
                      title: e.key,
                      value: e.value,
                      radius: 60,
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= LIST TRANSAKSI =================
  Widget _buildTransaksiList() {
    return Column(
      children: transaksiList.map((t) {
        return Card(
          child: ListTile(
            title: Text("Rp ${t.nominal}"),
            subtitle: Text(
                "${t.hari}, ${t.waktu.hour}:${t.waktu.minute} | ${t.kotakAmalId}"),
            trailing: Text(t.periodeKhusus),
          ),
        );
      }).toList(),
    );
  }
}
