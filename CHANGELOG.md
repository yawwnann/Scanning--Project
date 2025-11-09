## Changelog

### Version 1.0.0 (2025-11-08)

#### 🎉 Initial Release

**Features:**
- ✨ Scanning KTM menggunakan QR Code/Barcode
- ✨ CRUD lengkap untuk data mahasiswa
- ✨ SQLite database untuk penyimpanan lokal
- ✨ Search dan filter data mahasiswa
- ✨ Detail view dengan UI menarik
- ✨ Form validation
- ✨ Pull-to-refresh pada daftar

**Technical:**
- 📱 Flutter 3.9.0+
- 🗄️ SQLite (sqflite 2.4.2)
- 📷 Mobile Scanner (7.1.3)
- 🎨 Material Design 3
- ✅ Camera permission (Android & iOS)

**Database Schema:**
```sql
CREATE TABLE mahasiswa (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nim TEXT NOT NULL,
  nama_lengkap TEXT NOT NULL,
  nomor_plat TEXT NOT NULL,
  jenis_kendaraan TEXT NOT NULL,
  merk_kendaraan TEXT NOT NULL
)
```

**Screens:**
- Home Screen (Scanner)
- Mahasiswa List Screen
- Mahasiswa Detail Screen
- Add/Edit Mahasiswa Screen

**Documentation:**
- ✅ README.md
- ✅ PETUNJUK_PENGGUNAAN.md
- ✅ CARA_GENERATE_QR_CODE.md
- ✅ DEPLOYMENT_GUIDE.md
- ✅ CHANGELOG.md

---

### Future Updates

#### Planned for v1.1.0
- [ ] Dark mode support
- [ ] Export data to CSV
- [ ] Import data from CSV
- [ ] Generate QR Code in-app
- [ ] Statistics dashboard

#### Planned for v1.2.0
- [ ] Cloud backup (Firebase)
- [ ] Multi-user authentication
- [ ] Photo upload untuk kendaraan
- [ ] History/Log aktivitas
- [ ] Push notifications

#### Planned for v2.0.0
- [ ] Web version
- [ ] Desktop support
- [ ] Advanced reporting
- [ ] Integration dengan sistem kampus
- [ ] API backend support

---

### Bug Fixes & Improvements

Track all bugs and improvements here in future versions.

---

**Note:** Semantic versioning (MAJOR.MINOR.PATCH+BUILD)
- MAJOR: Breaking changes
- MINOR: New features (backward compatible)
- PATCH: Bug fixes
- BUILD: Build number increment
