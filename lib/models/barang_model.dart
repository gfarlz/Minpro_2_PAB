class Barang {
  final int? id;
  final String nama;
  final String tanggalMasuk;
  final int jumlah;

  Barang({
    this.id,
    required this.nama,
    required this.tanggalMasuk,
    required this.jumlah,
  });

  factory Barang.fromJson(Map<String, dynamic> json) {
    return Barang(
      id: json['id'],
      nama: json['nama'],
      tanggalMasuk: json['tanggal_masuk'],
      jumlah: json['jumlah'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'tanggal_masuk': tanggalMasuk,
      'jumlah': jumlah,
    };
  }
}