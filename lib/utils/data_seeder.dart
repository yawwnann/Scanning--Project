import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/mahasiswa.dart';

class DataSeeder {
  static Future<void> seedDummyData() async {
    final db = DatabaseHelper.instance;

    // Check if data already exists
    final existingData = await db.readAllMahasiswa();
    if (existingData.isNotEmpty) {
      if (kDebugMode) {
        print('Data dummy sudah ada, skip seeding');
      }
      return;
    }

    // Create dummy data
    final dummyData = [
      Mahasiswa(
        nim: '2024001',
        namaLengkap: 'Ahmad Rizki Pratama',
        nomorPlat: 'B 1234 XYZ',
        jenisKendaraan: 'Motor',
        merkKendaraan: 'Honda Beat',
      ),
      Mahasiswa(
        nim: '2024002',
        namaLengkap: 'Siti Nurhaliza',
        nomorPlat: 'B 5678 ABC',
        jenisKendaraan: 'Motor',
        merkKendaraan: 'Yamaha Mio',
      ),
      Mahasiswa(
        nim: '2024003',
        namaLengkap: 'Budi Santoso',
        nomorPlat: 'B 9012 DEF',
        jenisKendaraan: 'Mobil',
        merkKendaraan: 'Toyota Avanza',
      ),
      Mahasiswa(
        nim: '2024004',
        namaLengkap: 'Dewi Lestari',
        nomorPlat: 'B 3456 GHI',
        jenisKendaraan: 'Motor',
        merkKendaraan: 'Honda Vario',
      ),
      Mahasiswa(
        nim: '2024005',
        namaLengkap: 'Eko Prasetyo',
        nomorPlat: 'B 7890 JKL',
        jenisKendaraan: 'Motor',
        merkKendaraan: 'Suzuki Nex',
      ),
    ];

    // Insert dummy data
    for (var mahasiswa in dummyData) {
      await db.create(mahasiswa);
    }

    if (kDebugMode) {
      print('Data dummy berhasil ditambahkan: ${dummyData.length} mahasiswa');
    }
  }
}
