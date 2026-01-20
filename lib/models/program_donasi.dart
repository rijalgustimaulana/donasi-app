class ProgramDonasi {
  final String id;
  String nama;
  String deskripsi;
  String periode;
  String lokasi;
  int targetDana;

  // OTOMATIS SISTEM
  int totalTerkumpul;
  int jumlahDonatur;

  ProgramDonasi({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.periode,
    required this.lokasi,
    required this.targetDana,
    this.totalTerkumpul = 0,
    this.jumlahDonatur = 0,
  });
}
