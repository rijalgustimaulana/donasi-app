class TransaksiDonasi {
  final String idTransaksi;
  final String programId;
  final String kotakAmalId;

  final int nominal;

  // Waktu utama
  final DateTime waktu;

  // Metadata waktu (disimpan biar gampang analisis)
  final String hari;          // Senin, Selasa, ...
  final int mingguKe;         // minggu ke-berapa dalam bulan
  final int bulan;            // 1-12
  final int tahun;

  final String jenisHari;     // "Hari Biasa" / "Jum'at"
  final String periodeKhusus; // "Ramadhan" / "Non-Ramadhan"

  TransaksiDonasi({
    required this.idTransaksi,
    required this.programId,
    required this.kotakAmalId,
    required this.nominal,
    required this.waktu,
    required this.hari,
    required this.mingguKe,
    required this.bulan,
    required this.tahun,
    required this.jenisHari,
    required this.periodeKhusus,
  });
}
