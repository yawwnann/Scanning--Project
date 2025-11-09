# ⚡ QUICK REFERENCE - Scan KTM Smurf

## 🚀 Quick Commands

```bash
# Install dependencies
flutter pub get

# Run app
flutter run

# Analyze code
flutter analyze

# Build APK
flutter build apk --release

# Build with split
flutter build apk --split-per-abi

# Clean project
flutter clean
```

---

## 📁 File Structure Quick Reference

```
lib/
├── main.dart                          → Entry point
├── models/mahasiswa.dart              → Data model
├── database/database_helper.dart      → CRUD operations
├── screens/
│   ├── home_screen.dart               → Scanner
│   ├── mahasiswa_list_screen.dart     → List view
│   ├── mahasiswa_detail_screen.dart   → Detail view
│   └── add_edit_mahasiswa_screen.dart → Form
└── utils/data_seeder.dart             → Dummy data
```

---

## 🗄️ Database Operations

```dart
// Get instance
final db = DatabaseHelper.instance;

// Create
await db.create(mahasiswa);

// Read by NIM
await db.readByNim('2024001');

// Read all
await db.readAllMahasiswa();

// Update
await db.update(mahasiswa);

// Delete
await db.delete(id);

// Search
await db.searchMahasiswa(query);
```

---

## 📝 Model Structure

```dart
class Mahasiswa {
  int? id;
  String nim;
  String namaLengkap;
  String nomorPlat;
  String jenisKendaraan;
  String merkKendaraan;
}
```

---

## 🔍 Scanner Flow

```dart
1. Start scanning → isScanning = true
2. Camera detects QR → onBarcodeDetected()
3. Get NIM from barcode
4. Query database → readByNim(nim)
5. Show result or error
6. Stop scanning → isScanning = false
```

---

## 🎨 Navigation Routes

```dart
Home → Scanner (in-page)
Home → List (Navigator.push)
List → Detail (Navigator.push)
List → Add/Edit (Navigator.push)
Detail → Edit (Navigator.push)
```

---

## ⚙️ Configuration Files

| File | Purpose |
|------|---------|
| `pubspec.yaml` | Dependencies |
| `AndroidManifest.xml` | Android permissions |
| `Info.plist` | iOS permissions |
| `analysis_options.yaml` | Lint rules |

---

## 📱 Permissions

**Android:**
```xml
<uses-permission android:name="android.permission.CAMERA" />
```

**iOS:**
```xml
<key>NSCameraUsageDescription</key>
<string>Untuk scanning KTM</string>
```

---

## 🧪 Testing Quick Steps

1. **Add dummy data:**
   - Uncomment `DataSeeder.seedDummyData()` in main.dart
   - Run app once
   - Comment it back

2. **Generate QR Code:**
   - Visit: qr-code-generator.com
   - Type: Text
   - Content: `2024001`
   - Download & scan

3. **Test CRUD:**
   - ✅ Add new student
   - ✅ View list
   - ✅ Search
   - ✅ View detail
   - ✅ Edit data
   - ✅ Delete data

---

## 🐛 Common Issues & Fixes

| Issue | Fix |
|-------|-----|
| Kamera tidak jalan | Check permissions |
| Data tidak muncul | Verify NIM di database |
| Build error | `flutter clean && flutter pub get` |
| Scanner tidak detect | Cek pencahayaan & jarak |

---

## 📊 Dummy Data NIMs

- 2024001 → Ahmad Rizki Pratama
- 2024002 → Siti Nurhaliza
- 2024003 → Budi Santoso
- 2024004 → Dewi Lestari
- 2024005 → Eko Prasetyo

---

## 🔗 Documentation Links

- 📖 [README.md](README.md) - Main documentation
- 👤 [PETUNJUK_PENGGUNAAN.md](PETUNJUK_PENGGUNAAN.md) - User guide
- 🎨 [CARA_GENERATE_QR_CODE.md](CARA_GENERATE_QR_CODE.md) - QR tutorial
- 🚀 [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - Deploy guide
- ❓ [FAQ.md](FAQ.md) - Q&A
- 📋 [PROJECT_SUMMARY.md](PROJECT_SUMMARY.md) - Complete summary

---

## 💡 Tips

- 💾 Always backup before major changes
- 🔄 Use `flutter clean` when weird issues occur
- 📱 Test on real device for camera features
- 🎯 QR Code minimal 3x3 cm untuk scanning optimal
- ⚡ Use hot reload (r) untuk faster development
- 🔍 Use search in list untuk cari data cepat

---

## 🎯 Priority Actions

**First Time Setup:**
1. `flutter pub get`
2. Check permissions
3. Run app
4. Add dummy data (optional)

**Development:**
1. Make changes
2. Hot reload (r)
3. Test feature
4. Commit changes

**Before Deploy:**
1. Remove debug code
2. Test thoroughly
3. `flutter analyze`
4. Build release APK

---

**Keep this file bookmarked for quick access! 📌**
