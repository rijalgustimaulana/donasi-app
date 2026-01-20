import 'package:flutter/material.dart';
import '../models/program_donasi.dart';
import '../models/transaksi_donasi.dart';

/// ===========================
/// HELPER FUNCTION
/// ===========================

String _namaHari(int weekday) {
  const hari = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    "Jum'at",
    'Sabtu',
    'Minggu',
  ];
  return hari[weekday - 1];
}

/// Minggu ke-berapa dalam satu tahun
int _mingguKeTahun(DateTime date) {
  final firstDayOfYear = DateTime(date.year, 1, 1);
  final diffDays = date.difference(firstDayOfYear).inDays;
  return (diffDays / 7).ceil();
}

/// Dummy (nanti bisa pakai kalender Hijriah)
bool _isRamadhan(DateTime date) {
  return false;
}

/// ===========================
/// PROVIDER
/// ===========================

class DonasiProvider extends ChangeNotifier {
  final List<ProgramDonasi> _programList = [];
  final List<TransaksiDonasi> _transaksiList = [];

  List<ProgramDonasi> get programList => _programList;
  List<TransaksiDonasi> get transaksiList => _transaksiList;

  /// ===========================
  /// PROGRAM CRUD
  /// ===========================

  void tambahProgram(ProgramDonasi program) {
    _programList.add(program);
    notifyListeners();
  }

  void updateProgram(
    String id,
    String nama,
    String deskripsi,
    String periode,
    String lokasi,
    int targetDana,
  ) {
    final index = _programList.indexWhere((p) => p.id == id);
    if (index == -1) return;

    _programList[index]
      ..nama = nama
      ..deskripsi = deskripsi
      ..periode = periode
      ..lokasi = lokasi
      ..targetDana = targetDana;

    notifyListeners();
  }

  void hapusProgram(String id) {
    _programList.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  /// ===========================
  /// TRANSAKSI DONASI
  /// ===========================

  void tambahTransaksi({
    required String programId,
    required int nominal,
    required String kotakAmalId,
  }) {
    final programIndex =
        _programList.indexWhere((p) => p.id == programId);

    // Guard: jika program tidak ditemukan
    if (programIndex == -1) return;

    final now = DateTime.now();

    final transaksi = TransaksiDonasi(
      idTransaksi: now.microsecondsSinceEpoch.toString(),
      programId: programId,
      kotakAmalId: kotakAmalId,
      nominal: nominal,

      // Waktu utama (source of truth)
      waktu: now,

      // Metadata waktu (untuk UI & analitik)
      hari: _namaHari(now.weekday),
      mingguKe: _mingguKeTahun(now),
      bulan: now.month,
      tahun: now.year,
      jenisHari:
          now.weekday == DateTime.friday ? "Jum'at" : "Hari Biasa",
      periodeKhusus:
          _isRamadhan(now) ? "Ramadhan" : "Non-Ramadhan",
    );

    _transaksiList.add(transaksi);

    // Update data program
    final program = _programList[programIndex];
    program.totalTerkumpul += nominal;
    program.jumlahDonatur += 1;

    notifyListeners();
  }
}
