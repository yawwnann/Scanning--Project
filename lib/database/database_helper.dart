import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/mahasiswa.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('mahasiswa.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';

    await db.execute('''
      CREATE TABLE mahasiswa (
        id $idType,
        nim $textType,
        nama_lengkap $textType,
        nomor_plat $textType,
        jenis_kendaraan $textType,
        merk_kendaraan $textType
      )
    ''');
  }

  // Create
  Future<Mahasiswa> create(Mahasiswa mahasiswa) async {
    final db = await instance.database;
    final id = await db.insert('mahasiswa', mahasiswa.toMap());
    return mahasiswa.copyWith(id: id);
  }

  // Read single mahasiswa by NIM
  Future<Mahasiswa?> readByNim(String nim) async {
    final db = await instance.database;
    final maps = await db.query(
      'mahasiswa',
      columns: ['id', 'nim', 'nama_lengkap', 'nomor_plat', 'jenis_kendaraan', 'merk_kendaraan'],
      where: 'nim = ?',
      whereArgs: [nim],
    );

    if (maps.isNotEmpty) {
      return Mahasiswa.fromMap(maps.first);
    } else {
      return null;
    }
  }

  // Read all mahasiswa
  Future<List<Mahasiswa>> readAllMahasiswa() async {
    final db = await instance.database;
    const orderBy = 'nama_lengkap ASC';
    final result = await db.query('mahasiswa', orderBy: orderBy);

    return result.map((json) => Mahasiswa.fromMap(json)).toList();
  }

  // Update
  Future<int> update(Mahasiswa mahasiswa) async {
    final db = await instance.database;
    return db.update(
      'mahasiswa',
      mahasiswa.toMap(),
      where: 'id = ?',
      whereArgs: [mahasiswa.id],
    );
  }

  // Delete
  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'mahasiswa',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Search mahasiswa
  Future<List<Mahasiswa>> searchMahasiswa(String query) async {
    final db = await instance.database;
    final result = await db.query(
      'mahasiswa',
      where: 'nim LIKE ? OR nama_lengkap LIKE ? OR nomor_plat LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );

    return result.map((json) => Mahasiswa.fromMap(json)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}

extension MahasiswaExtension on Mahasiswa {
  Mahasiswa copyWith({
    int? id,
    String? nim,
    String? namaLengkap,
    String? nomorPlat,
    String? jenisKendaraan,
    String? merkKendaraan,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      nomorPlat: nomorPlat ?? this.nomorPlat,
      jenisKendaraan: jenisKendaraan ?? this.jenisKendaraan,
      merkKendaraan: merkKendaraan ?? this.merkKendaraan,
    );
  }
}
