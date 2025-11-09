# Sistem Scanning KTM Mahasiswa (Smurf Project)

<div align="center">
  
  ![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
  ![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
  ![SQLite](https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white)
  
  **Aplikasi Mobile untuk Scanning KTM dan Manajemen Data Kendaraan Mahasiswa**
  
</div>

---

## 📱 Tentang Aplikasi

Sistem Scanning KTM (Kartu Tanda Mahasiswa) adalah aplikasi mobile berbasis Flutter yang dirancang untuk memudahkan pengelolaan data kendaraan mahasiswa. Dengan melakukan scan QR Code/Barcode pada KTM yang berisi NIM mahasiswa, aplikasi akan menampilkan informasi lengkap tentang kendaraan yang terdaftar.

### ✨ Fitur Utama

- 🔍 **Scanning KTM** - Scan QR Code/Barcode NIM mahasiswa menggunakan kamera
- 📝 **CRUD Mahasiswa** - Tambah, Lihat, Edit, dan Hapus data mahasiswa
- 🗄️ **SQLite Database** - Penyimpanan data lokal yang efisien
- 🔎 **Search & Filter** - Pencarian data mahasiswa dengan cepat
- 📊 **Detail View** - Tampilan detail informasi kendaraan yang menarik
- 🎨 **Modern UI** - Interface yang user-friendly dan responsive

## 🎯 Data yang Dikelola

Setiap mahasiswa memiliki data:
- **NIM** - Nomor Induk Mahasiswa (sebagai identifier)
- **Nama Lengkap** - Nama lengkap mahasiswa
- **Nomor Plat** - Nomor plat kendaraan
- **Jenis Kendaraan** - Motor atau Mobil
- **Merk Kendaraan** - Merk/brand kendaraan

## 🚀 Quick Start

### Prasyarat
- Flutter SDK (3.9.0 atau lebih baru)
- Android Studio / VS Code
- Android Device/Emulator atau iOS Device/Simulator

### Instalasi

1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd flutter_project_smurf
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Jalankan Aplikasi**
   ```bash
   flutter run
   ```

## 📚 Dokumentasi Lengkap

- 📖 [**Petunjuk Penggunaan**](PETUNJUK_PENGGUNAAN.md) - Panduan lengkap menggunakan aplikasi
- 🎨 [**Cara Generate QR Code**](CARA_GENERATE_QR_CODE.md) - Tutorial membuat QR Code untuk testing
- 🚀 [**Deployment Guide**](DEPLOYMENT_GUIDE.md) - Panduan build dan deploy aplikasi

## 🏗️ Struktur Project

```
lib/
├── main.dart                          # Entry point aplikasi
├── models/
│   └── mahasiswa.dart                 # Model data mahasiswa
├── database/
│   └── database_helper.dart           # SQLite database helper & CRUD
├── screens/
│   ├── home_screen.dart               # Home dengan scanner
│   ├── mahasiswa_list_screen.dart     # Daftar mahasiswa
│   ├── mahasiswa_detail_screen.dart   # Detail mahasiswa
│   └── add_edit_mahasiswa_screen.dart # Form tambah/edit
└── utils/
    └── data_seeder.dart               # Helper untuk dummy data
```

## 🔧 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  sqflite: ^2.4.2           # SQLite database
  path_provider: ^2.1.0     # Path utilities
  path: ^1.9.0              # Path management
  mobile_scanner: ^7.1.3    # QR/Barcode scanner
```

## 📸 Screenshots

### Home Screen
- Halaman utama dengan tombol mulai scan
- Quick access ke daftar mahasiswa
- FAB untuk tambah data

### Scanner Screen
- Live camera preview
- Auto-detect QR Code/Barcode
- Instant result display

### List Screen
- Daftar semua mahasiswa
- Search functionality
- Pull-to-refresh
- Quick actions (Edit/Delete)

### Detail Screen
- Informasi lengkap mahasiswa
- Data kendaraan dengan icon
- Modern card design

### Form Screen
- Input data mahasiswa baru
- Edit data existing
- Validation form

## 🎓 Use Case

Aplikasi ini cocok untuk:
- **Kampus** - Manajemen parkir kendaraan mahasiswa
- **Organisasi** - Pendataan anggota dan kendaraan
- **Event** - Check-in peserta dengan scan KTM
- **Security** - Verifikasi kepemilikan kendaraan

## 🧪 Testing

### Data Dummy untuk Testing

Uncomment baris berikut di `lib/main.dart`:
```dart
await DataSeeder.seedDummyData();
```

Data yang akan ditambahkan:
- 2024001 - Ahmad Rizki Pratama (Honda Beat)
- 2024002 - Siti Nurhaliza (Yamaha Mio)
- 2024003 - Budi Santoso (Toyota Avanza)
- 2024004 - Dewi Lestari (Honda Vario)
- 2024005 - Eko Prasetyo (Suzuki Nex)

### Generate QR Code

Buat QR Code dengan content NIM (misal: `2024001`) menggunakan:
- https://www.qr-code-generator.com/
- https://qr.io/
- Python script (lihat dokumentasi)

## 🔐 Permissions

### Android
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" />
```

### iOS
```xml
<key>NSCameraUsageDescription</key>
<string>Aplikasi membutuhkan akses kamera untuk scanning KTM</string>
```

## 🛠️ Build Commands

```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release

# App Bundle
flutter build appbundle --release

# Split per ABI
flutter build apk --split-per-abi
```

## 🐛 Troubleshooting

### Kamera tidak berfungsi
- Pastikan permission sudah diberikan
- Restart aplikasi
- Check AndroidManifest.xml & Info.plist

### Data tidak muncul setelah scan
- Pastikan QR Code hanya berisi NIM
- Cek data dengan NIM tersebut ada di database
- NIM harus exact match

### Build error
```bash
flutter clean
flutter pub get
flutter build apk
```

## 🔮 Roadmap / Future Features

- [ ] Export/Import database (CSV/Excel)
- [ ] Generate QR Code dari dalam aplikasi
- [ ] Statistik dan laporan kendaraan
- [ ] Cloud backup database
- [ ] Multi-user dengan authentication
- [ ] Dark mode theme
- [ ] Notification system
- [ ] Foto kendaraan
- [ ] History/Log aktivitas

## 👨‍💻 Development

### Setup Development Environment

1. Install Flutter SDK
2. Setup Editor (VS Code/Android Studio)
3. Clone repository
4. Run `flutter pub get`
5. Connect device/emulator
6. Run `flutter run`

### Code Style

Project ini mengikuti:
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- Flutter best practices
- Material Design guidelines

## 📄 License

Project ini dibuat untuk keperluan pembelajaran dan pengembangan sistem informasi.

## 🤝 Contributing

Contributions, issues, dan feature requests sangat diterima!

## 📞 Support

Jika ada pertanyaan atau issue:
1. Check dokumentasi terlebih dahulu
2. Search di existing issues
3. Buat issue baru jika diperlukan

---

<div align="center">
  
  **Dibuat dengan ❤️ menggunakan Flutter**
  
  ⭐ Star project ini jika membantu!
  
</div>
