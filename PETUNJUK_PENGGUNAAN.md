# Sistem Scanning KTM Mahasiswa

Aplikasi Flutter untuk scanning Kartu Tanda Mahasiswa (KTM) yang menampilkan data kendaraan mahasiswa menggunakan SQLite.

## Fitur Aplikasi

### 1. **Scanning KTM (QR Code/Barcode)**
- Scan NIM mahasiswa dari KTM menggunakan kamera
- Otomatis menampilkan data kendaraan berdasarkan NIM
- Notifikasi jika data tidak ditemukan

### 2. **CRUD Data Mahasiswa**
- ✅ **Create**: Tambah data mahasiswa baru
- 📖 **Read**: Lihat daftar dan detail mahasiswa
- ✏️ **Update**: Edit data mahasiswa
- 🗑️ **Delete**: Hapus data mahasiswa

### 3. **Database SQLite**
Data disimpan secara lokal dengan struktur:
- ID (Auto Increment)
- NIM
- Nama Lengkap
- Nomor Plat
- Jenis Kendaraan
- Merk Kendaraan

### 4. **Fitur Tambahan**
- Pencarian data mahasiswa
- Refresh data dengan pull-to-refresh
- UI yang modern dan user-friendly

## Cara Menggunakan Aplikasi

### 1. Menambah Data Mahasiswa
1. Tekan tombol **"+"** (FloatingActionButton) di halaman utama
2. Isi formulir:
   - NIM
   - Nama Lengkap
   - Jenis Kendaraan (Motor/Mobil)
   - Merk Kendaraan
   - Nomor Plat
3. Tekan **"Tambah Data"**

### 2. Scanning KTM
1. Di halaman utama, tekan tombol **"Mulai Scan"**
2. Arahkan kamera ke QR Code/Barcode yang berisi NIM mahasiswa
3. Aplikasi akan otomatis menampilkan detail mahasiswa
4. Tekan **"Berhenti Scan"** untuk kembali

### 3. Melihat Daftar Mahasiswa
1. Tekan tombol **"Lihat Semua Data"** atau ikon list di app bar
2. Gunakan kolom pencarian untuk mencari data
3. Tap pada item untuk melihat detail
4. Pull down untuk refresh data

### 4. Edit Data Mahasiswa
**Cara 1:**
1. Buka detail mahasiswa
2. Tekan ikon **edit** di app bar
3. Ubah data yang diperlukan
4. Tekan **"Simpan Perubahan"**

**Cara 2:**
1. Di daftar mahasiswa, tekan tombol menu (3 titik)
2. Pilih **"Edit"**
3. Ubah data dan simpan

### 5. Hapus Data Mahasiswa
1. Di daftar mahasiswa, tekan tombol menu (3 titik)
2. Pilih **"Hapus"**
3. Konfirmasi penghapusan

## Cara Membuat QR Code untuk Testing

Untuk testing aplikasi, Anda perlu membuat QR Code yang berisi NIM mahasiswa:

### Online Generator (Mudah):
1. Buka website: https://www.qr-code-generator.com/
2. Pilih "Text"
3. Masukkan NIM mahasiswa (contoh: 2024001)
4. Klik "Create QR Code"
5. Download dan print

### Atau gunakan tools lain:
- https://qr.io/
- https://www.the-qrcode-generator.com/
- Google Chrome Extension: QR Code Generator

## Struktur Project

```
lib/
├── main.dart                          # Entry point aplikasi
├── models/
│   └── mahasiswa.dart                 # Model data mahasiswa
├── database/
│   └── database_helper.dart           # SQLite database helper
└── screens/
    ├── home_screen.dart               # Halaman utama dengan scanner
    ├── mahasiswa_list_screen.dart     # Daftar mahasiswa
    ├── mahasiswa_detail_screen.dart   # Detail mahasiswa
    └── add_edit_mahasiswa_screen.dart # Form tambah/edit
```

## Dependencies yang Digunakan

```yaml
dependencies:
  sqflite: ^2.4.2           # SQLite database
  path_provider: ^2.1.0     # Path untuk database
  path: ^1.9.0              # Path utilities
  mobile_scanner: ^7.1.3    # Scanner QR/Barcode
```

## Instalasi dan Menjalankan Aplikasi

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Jalankan Aplikasi
```bash
flutter run
```

### 3. Build APK (Android)
```bash
flutter build apk --release
```

## Contoh Data Testing

Anda bisa menambahkan data berikut untuk testing:

| NIM      | Nama Lengkap        | Jenis      | Merk        | Plat        |
|----------|---------------------|------------|-------------|-------------|
| 2024001  | Ahmad Rizki         | Motor      | Honda Beat  | B 1234 XYZ  |
| 2024002  | Siti Nurhaliza      | Motor      | Yamaha Mio  | B 5678 ABC  |
| 2024003  | Budi Santoso        | Mobil      | Toyota Avanza| B 9012 DEF |
| 2024004  | Dewi Lestari        | Motor      | Honda Vario | B 3456 GHI  |

## Troubleshooting

### Kamera Tidak Berfungsi
- Pastikan permission kamera sudah diberikan
- Cek AndroidManifest.xml sudah ada permission CAMERA
- Restart aplikasi

### Data Tidak Muncul Setelah Scan
- Pastikan QR Code berisi NIM yang benar
- Cek data mahasiswa dengan NIM tersebut sudah ada di database
- Data NIM harus exact match (case sensitive)

### Database Error
- Hapus aplikasi dan install ulang
- Clear app data dari settings Android

## Fitur Pengembangan Selanjutnya

- [ ] Export/Import data ke CSV/Excel
- [ ] Generate QR Code langsung dari aplikasi
- [ ] Statistik kendaraan mahasiswa
- [ ] Backup database ke cloud
- [ ] Multi-language support
- [ ] Dark mode
- [ ] Filter berdasarkan jenis kendaraan
- [ ] Validasi nomor plat kendaraan

## Catatan Penting

⚠️ **Permission Camera**: Aplikasi membutuhkan permission kamera untuk scanning
⚠️ **Testing**: Gunakan QR Code generator untuk membuat kode testing
⚠️ **Database**: Data tersimpan lokal, backup secara berkala

## Lisensi

Project ini dibuat untuk keperluan pembelajaran dan pengembangan sistem informasi kampus.

---

**Dibuat dengan ❤️ menggunakan Flutter**
