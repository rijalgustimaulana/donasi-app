import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class LaporanPage extends StatelessWidget {
  const LaporanPage({super.key});

  Future<void> printPdf() async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (_) => pw.Center(
          child: pw.Text("Laporan Donasi Periode"),
        ),
      ),
    );
    await Printing.layoutPdf(onLayout: (_) => pdf.save());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Laporan Donasi")),
      body: Center(
        child: ElevatedButton(
          onPressed: printPdf,
          child: const Text("Cetak PDF"),
        ),
      ),
    );
  }
}
