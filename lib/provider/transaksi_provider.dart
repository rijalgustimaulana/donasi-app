import 'package:flutter/material.dart';
import '../models/transaksi_donasi.dart';

class TransaksiProvider with ChangeNotifier {
  final List<TransaksiDonasi> _transaksiList = [];

  List<TransaksiDonasi> get transaksiList => _transaksiList;

  // helper nama hari
  String _namaHari(int weekday) {
    return [
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jum'at",
      "Sabtu",
      "Minggu"
    ][weekday - 1];
  }

  // helper minggu ke-berapa dalam bulan
  int _mingguKe(DateTime date) {
    return ((date.day - 1) / 7).floor() + 1;
  }

  // simulasi cek Ramadhan (dummy aman utk UI)
  String _periodeKhusus(int bulan) {
    // contoh: anggap Ramadhan bulan 3–4
    return (bulan == 3 || bulan == 4)
        ? "Ramadhan"
        : "Non-Ramadhan";
  }

  void tambahTransaksi({
    required int nominal,
    required String programId,
    required String kotakAmalId,
  }) {
    final now = DateTime.now();

    final transaksi = TransaksiDonasi(
      idTransaksi: now.millisecondsSinceEpoch.toString(),
      programId: programId,
      kotakAmalId: kotakAmalId,
      nominal: nominal,

      // waktu utama
      waktu: now,

      // metadata waktu
      hari: _namaHari(now.weekday),
      mingguKe: _mingguKe(now),
      bulan: now.month,
      tahun: now.year,
      jenisHari: now.weekday == DateTime.friday
          ? "Jum'at"
          : "Hari Biasa",
      periodeKhusus: _periodeKhusus(now.month),
    );

    _transaksiList.insert(0, transaksi);
    notifyListeners();
  }
}
