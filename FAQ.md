# FAQ (Frequently Asked Questions)

## 📱 Umum

### Q: Apa itu aplikasi Scan KTM Smurf?
**A:** Aplikasi mobile berbasis Flutter untuk scanning Kartu Tanda Mahasiswa (KTM) dan menampilkan data kendaraan mahasiswa menggunakan database SQLite lokal.

### Q: Platform apa saja yang didukung?
**A:** Saat ini aplikasi mendukung:
- ✅ Android (5.0 Lollipop ke atas)
- ✅ iOS (12.0 ke atas)
- 🔜 Web (dalam pengembangan)

### Q: Apakah aplikasi ini gratis?
**A:** Ya, aplikasi ini gratis dan open-source untuk keperluan pembelajaran.

---

## 🔍 Scanning & QR Code

### Q: Format QR Code seperti apa yang didukung?
**A:** QR Code harus berisi **NIM murni** tanpa tambahan karakter. Contoh yang benar: `2024001`

### Q: Apakah bisa scan barcode?
**A:** Ya, aplikasi mendukung berbagai format:
- QR Code
- Code 128
- Code 39
- EAN-13
- UPC-A
- Dan format barcode lainnya

### Q: QR Code tidak terbaca, kenapa?
**A:** Beberapa kemungkinan:
- Pencahayaan kurang
- Jarak kamera terlalu dekat/jauh (ideal: 10-20cm)
- QR Code terlalu kecil (minimal 3x3cm)
- QR Code blur atau rusak
- Ada refleksi cahaya

### Q: Bagaimana cara membuat QR Code untuk testing?
**A:** Lihat file [CARA_GENERATE_QR_CODE.md](CARA_GENERATE_QR_CODE.md) untuk panduan lengkap.

### Q: Apakah bisa scan dari gambar di galeri?
**A:** Saat ini belum, hanya support live camera scanning. Fitur ini mungkin ditambahkan di versi mendatang.

---

## 💾 Database & Data

### Q: Di mana data disimpan?
**A:** Data disimpan secara lokal di device menggunakan SQLite database.

### Q: Apakah data aman?
**A:** Data tersimpan lokal di device Anda. Namun, disarankan untuk melakukan backup berkala.

### Q: Berapa banyak data yang bisa disimpan?
**A:** Tidak ada batasan spesifik, tergantung storage device. SQLite dapat menyimpan jutaan record.

### Q: Bagaimana cara backup data?
**A:** Saat ini belum ada fitur backup otomatis. Anda bisa:
- Export database file manual
- Menunggu fitur export/import di update mendatang

### Q: Data hilang setelah uninstall, kenapa?
**A:** Ya, data lokal akan terhapus saat uninstall. Pastikan backup sebelum uninstall.

### Q: Apakah bisa import data dari Excel/CSV?
**A:** Fitur ini belum tersedia di v1.0.0, tapi direncanakan untuk versi mendatang.

---

## ⚙️ Instalasi & Setup

### Q: Bagaimana cara install aplikasi?
**A:** 
1. Download APK (Android) atau IPA (iOS)
2. Install di device
3. Berikan permission kamera
4. Aplikasi siap digunakan

### Q: Kenapa minta permission kamera?
**A:** Permission kamera diperlukan untuk scanning QR Code/Barcode pada KTM.

### Q: Aplikasi crash saat dibuka, kenapa?
**A:** Coba:
1. Clear app data di settings
2. Reinstall aplikasi
3. Pastikan OS version didukung (Android 5.0+ / iOS 12.0+)

### Q: Bagaimana cara update aplikasi?
**A:** Download versi terbaru dan install (akan replace versi lama).

---

## 🔧 Fitur & Penggunaan

### Q: Bagaimana cara menambah data mahasiswa?
**A:** 
1. Tap tombol **+** (FloatingActionButton)
2. Isi form dengan lengkap
3. Tap **Tambah Data**

### Q: Bagaimana cara edit data?
**A:** Ada 2 cara:
1. Buka detail mahasiswa → tap icon edit
2. Di list → tap menu (3 titik) → pilih Edit

### Q: Bagaimana cara hapus data?
**A:** Di list mahasiswa → tap menu (3 titik) → pilih Hapus → Konfirmasi

### Q: Apakah ada fitur search?
**A:** Ya, di halaman list terdapat search bar untuk mencari berdasarkan NIM, Nama, atau Plat.

### Q: Bagaimana cara scan KTM?
**A:** 
1. Tap **Mulai Scan** di home screen
2. Arahkan kamera ke QR Code pada KTM
3. Aplikasi akan otomatis detect dan tampilkan data

---

## 🐛 Troubleshooting

### Q: Kamera tidak berfungsi
**A:** 
- Pastikan permission kamera sudah diberikan
- Check di Settings → Apps → Scan KTM → Permissions
- Restart aplikasi
- Restart device jika masih bermasalah

### Q: Data tidak muncul setelah scan
**A:** 
- Pastikan QR Code berisi NIM yang benar
- Cek data dengan NIM tersebut sudah ada di database
- NIM harus exact match (case sensitive jika ada huruf)

### Q: Database error/corrupt
**A:** 
1. Backup data jika memungkinkan
2. Clear app data
3. Reinstall aplikasi
4. Input ulang data

### Q: Aplikasi lambat/lag
**A:** 
- Close aplikasi lain yang running
- Clear cache aplikasi
- Pastikan storage device tidak penuh
- Restart device

### Q: Build error saat development
**A:** 
```bash
flutter clean
flutter pub get
flutter build apk
```

---

## 👨‍💻 Development

### Q: Teknologi apa yang digunakan?
**A:** 
- Flutter 3.9.0+
- Dart
- SQLite (sqflite)
- Mobile Scanner
- Material Design 3

### Q: Bagaimana cara contribute?
**A:** 
1. Fork repository
2. Create feature branch
3. Commit changes
4. Push ke branch
5. Create Pull Request

### Q: Di mana source code-nya?
**A:** Source code tersedia di repository Git (jika public).

### Q: Apakah ada dokumentasi API?
**A:** Lihat komentar di source code, terutama di:
- `lib/database/database_helper.dart`
- `lib/models/mahasiswa.dart`

---

## 🔮 Fitur Mendatang

### Q: Apakah akan ada dark mode?
**A:** Ya, direncanakan di v1.1.0

### Q: Kapan fitur export/import tersedia?
**A:** Direncanakan di v1.1.0

### Q: Apakah akan ada versi web?
**A:** Ya, dalam roadmap v2.0.0

### Q: Bisa request fitur baru?
**A:** Tentu! Silakan buat issue di repository atau hubungi developer.

### Q: Apakah akan ada cloud sync?
**A:** Direncanakan menggunakan Firebase di v1.2.0

---

## 📞 Support

### Q: Bagaimana cara melaporkan bug?
**A:** 
1. Check existing issues terlebih dahulu
2. Buat issue baru dengan detail:
   - Device & OS version
   - App version
   - Steps to reproduce
   - Screenshot jika ada

### Q: Di mana bisa bertanya lebih lanjut?
**A:** 
- Check dokumentasi lengkap
- Buat issue di repository
- Contact developer

### Q: Ada tutorial video?
**A:** Saat ini belum ada, namun dokumentasi tertulis sudah lengkap di:
- README.md
- PETUNJUK_PENGGUNAAN.md

---

## 📚 Resources

- [Dokumentasi Flutter](https://flutter.dev/docs)
- [SQLite Documentation](https://www.sqlite.org/docs.html)
- [Material Design](https://m3.material.io/)
- [Dart Language](https://dart.dev/)

---

**Tidak menemukan jawaban? Buat issue baru atau hubungi developer! 📧**
