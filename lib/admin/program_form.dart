import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/donasi_provider.dart';
import '../models/program_donasi.dart';

int parseRupiah(String value) {
  final clean = value
      .replaceAll('Rp', '')
      .replaceAll('.', '')
      .replaceAll(',', '')
      .replaceAll(' ', '')
      .trim();

  return int.tryParse(clean) ?? 0;
}

class ProgramForm extends StatefulWidget {
  final ProgramDonasi? program;

  const ProgramForm({super.key, this.program});

  @override
  State<ProgramForm> createState() => _ProgramFormState();
}

class _ProgramFormState extends State<ProgramForm> {
  final namaController = TextEditingController();
  final deskripsiController = TextEditingController();
  final periodeController = TextEditingController();
  final lokasiController = TextEditingController();
  final targetController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.program != null) {
      namaController.text = widget.program!.nama;
      deskripsiController.text = widget.program!.deskripsi;
      periodeController.text = widget.program!.periode;
      lokasiController.text = widget.program!.lokasi;
      targetController.text = widget.program!.targetDana.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.program == null ? "Tambah Program" : "Edit Program"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: "Nama Program"),
            ),
            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(labelText: "Deskripsi"),
            ),
            TextField(
              controller: periodeController,
              decoration: const InputDecoration(labelText: "Periode"),
            ),
            TextField(
              controller: lokasiController,
              decoration: const InputDecoration(labelText: "Lokasi"),
            ),
            TextField(
              controller: targetController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Target Dana"),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Batal"),
        ),
        ElevatedButton(
          onPressed: () {
            final provider = context.read<DonasiProvider>();

            if (widget.program == null) {
              provider.tambahProgram(
                ProgramDonasi(
                  id: DateTime.now().toString(),
                  nama: namaController.text,
                  deskripsi: deskripsiController.text,
                  periode: periodeController.text,
                  lokasi: lokasiController.text,
                  targetDana: parseRupiah(targetController.text),
                ),
              );
            } else {
              provider.updateProgram(
                widget.program!.id,
                namaController.text,
                deskripsiController.text,
                periodeController.text,
                lokasiController.text,
                parseRupiah(targetController.text),
              );
            }

            Navigator.pop(context);
          },
          child: const Text("Simpan"),
        ),
      ],
    );
  }
}
