class Pesanan {
  final int id;
  final String namaAdmin;
  final String jenisLayanan;
  final String opsiKendaraan;
  final String lokasi;
  final String waktu;
  final String catatan;
  final int total;
  final String metodePembayaran;
  final String status;

  Pesanan({
    required this.id,
    required this.namaAdmin,
    required this.jenisLayanan,
    required this.opsiKendaraan,
    required this.lokasi,
    required this.waktu,
    required this.catatan,
    required this.total,
    required this.metodePembayaran,
    required this.status,
  });

  factory Pesanan.fromJson(Map<String, dynamic> json) {
    return Pesanan(
      id: json['id'],
      namaAdmin: json['nama_admin'],
      jenisLayanan: json['jenis_layanan'],
      opsiKendaraan: json['opsi_kendaraan'],
      lokasi: json['lokasi'],
      waktu: json['waktu'],
      catatan: json['catatan'],
      total: json['total'],
      metodePembayaran: json['metode_pembayaran'],
      status: json['status'],
    );
  }
}
