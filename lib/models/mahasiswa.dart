class Mahasiswa {
  int? id;
  String nim;
  String namaLengkap;
  String nomorPlat;
  String jenisKendaraan;
  String merkKendaraan;

  Mahasiswa({
    this.id,
    required this.nim,
    required this.namaLengkap,
    required this.nomorPlat,
    required this.jenisKendaraan,
    required this.merkKendaraan,
  });

  // Convert a Mahasiswa object to a Map object
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nim': nim,
      'nama_lengkap': namaLengkap,
      'nomor_plat': nomorPlat,
      'jenis_kendaraan': jenisKendaraan,
      'merk_kendaraan': merkKendaraan,
    };
  }

  // Convert a Map object to a Mahasiswa object
  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      id: map['id'],
      nim: map['nim'],
      namaLengkap: map['nama_lengkap'],
      nomorPlat: map['nomor_plat'],
      jenisKendaraan: map['jenis_kendaraan'],
      merkKendaraan: map['merk_kendaraan'],
    );
  }

  @override
  String toString() {
    return 'Mahasiswa{id: $id, nim: $nim, namaLengkap: $namaLengkap, nomorPlat: $nomorPlat, jenisKendaraan: $jenisKendaraan, merkKendaraan: $merkKendaraan}';
  }
}
